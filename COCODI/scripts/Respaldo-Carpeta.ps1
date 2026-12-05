<#
Respaldo-Carpeta.ps1
Copia completa de una carpeta (normalmente de red) a una carpeta con fecha dentro de un destino
(normalmente la NAS), con verificacion, rotacion de copias y registro.
Pensado para correr desde el Programador de tareas de Windows, sin sesion iniciada.

No contiene contrasenas: el acceso a la NAS usa las credenciales guardadas en el Administrador de
credenciales de la cuenta de Windows que ejecuta la tarea (cmdkey).

Codigos de salida:
  0 = OK
  1 = advertencia (bases en uso, hash distinto, o cantidad/tamano distintos entre origen y copia)
  2 = destino inaccesible
  3 = origen inaccesible
  4 = errores durante la copia
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Nombre,
    [Parameter(Mandatory)][string]$Origen,
    [Parameter(Mandatory)][string]$DestinoRaiz,
    [int]$Copias = 60,
    [string]$LogDir = 'C:\Respaldos\logs',
    [switch]$VerificarFdb,
    [int]$Intentos = 3,
    [int]$EsperaSegundos = 300,
    [string]$Marca = ''
)

$ErrorActionPreference = 'Stop'
$inicio = Get-Date
if ($Marca -eq '') { $Marca = $inicio.ToString('yyyy-MM-dd_HHmm') }
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$log = Join-Path $LogDir ('{0}_{1}.log' -f $Nombre, $Marca)
$resumenCsv = Join-Path $LogDir 'resumen_respaldos.csv'

function Escribir-Log([string]$Mensaje) {
    $linea = '{0:yyyy-MM-dd HH:mm:ss}  {1}' -f (Get-Date), $Mensaje
    Add-Content -Path $log -Value $linea -Encoding UTF8
    Write-Host $linea
}

$codigo = 0
$notas = @()
$carpetaFinal = ''
$nArchivos = 0
$tamano = 0

try {
    Escribir-Log "Inicio del respaldo '$Nombre'. Origen: $Origen | Destino: $DestinoRaiz | Copias a conservar: $Copias"

    if (-not (Test-Path -LiteralPath $DestinoRaiz)) { $codigo = 2; throw "Destino inaccesible: $DestinoRaiz" }
    if (-not (Test-Path -LiteralPath $Origen)) { $codigo = 3; throw "Origen inaccesible: $Origen" }

    # 1. Si hay bases Firebird, comprobar que no estan en uso (apertura exclusiva de prueba).
    $enUso = @()
    if ($VerificarFdb) {
        for ($i = 1; $i -le $Intentos; $i++) {
            $enUso = @()
            foreach ($f in Get-ChildItem -LiteralPath $Origen -Recurse -File -Filter *.FDB -Force) {
                try {
                    $fs = [System.IO.File]::Open($f.FullName, 'Open', 'Read', 'None')
                    $fs.Close()
                }
                catch [System.IO.IOException] { $enUso += $f.Name }
                catch { Escribir-Log "No se pudo comprobar $($f.Name): $($_.Exception.Message)" }
            }
            if ($enUso.Count -eq 0) { Escribir-Log "Bases .FDB sin uso (intento $i)."; break }
            Escribir-Log "Intento ${i}: bases en uso: $($enUso -join ', ')"
            if ($i -lt $Intentos) { Escribir-Log "Espero $EsperaSegundos s antes de reintentar."; Start-Sleep -Seconds $EsperaSegundos }
        }
        if ($enUso.Count -gt 0) { $notas += 'Bases en uso al copiar'; $codigo = [Math]::Max($codigo, 1) }
    }

    # 2. Copia completa a una carpeta con fecha.
    $nombreCarpeta = $Marca
    if ($enUso.Count -gt 0) { $nombreCarpeta += '_ENUSO' }
    $destino = Join-Path $DestinoRaiz $nombreCarpeta
    $carpetaFinal = $nombreCarpeta
    $logRobocopy = Join-Path $LogDir ('robocopy_{0}_{1}.log' -f $Nombre, $Marca)
    $ra = @($Origen, $destino, '/E', '/R:2', '/W:5', '/COPY:DAT', '/DCOPY:T', '/NP', "/LOG:$logRobocopy")
    & robocopy @ra | Out-Null
    $rc = $LASTEXITCODE
    Escribir-Log "robocopy termino con codigo $rc (0 a 7 = sin errores, 8 o mas = errores). Detalle: $logRobocopy"
    if ($rc -ge 8) { $codigo = 4; throw "Errores durante la copia (codigo de robocopy $rc)" }

    # 3. Verificar cantidad y tamano entre origen y copia.
    $src = @(Get-ChildItem -LiteralPath $Origen -Recurse -File -Force)
    $dst = @(Get-ChildItem -LiteralPath $destino -Recurse -File -Force)
    $bytesSrc = ($src | Measure-Object Length -Sum).Sum
    $bytesDst = ($dst | Measure-Object Length -Sum).Sum
    $nArchivos = $dst.Count
    $tamano = $bytesDst
    Escribir-Log ('Origen: {0} archivos, {1:N1} MiB. Copia: {2} archivos, {3:N1} MiB.' -f $src.Count, ($bytesSrc / 1MB), $dst.Count, ($bytesDst / 1MB))
    if ($src.Count -ne $dst.Count -or $bytesSrc -ne $bytesDst) {
        $notas += 'Origen y copia difieren en cantidad o tamano'
        $codigo = [Math]::Max($codigo, 1)
        Escribir-Log 'ADVERTENCIA: origen y copia difieren en cantidad o tamano (puede haber cambiado el origen durante la copia).'
    }

    # 4. Comparar el hash de las bases Firebird entre origen y copia.
    if ($VerificarFdb) {
        $raiz = $Origen.TrimEnd('\')
        $difHash = @()
        foreach ($f in $src | Where-Object { $_.Extension -ieq '.FDB' }) {
            $rel = $f.FullName.Substring($raiz.Length).TrimStart('\')
            $copia = Join-Path $destino $rel
            try {
                $h1 = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash
                $h2 = (Get-FileHash -LiteralPath $copia -Algorithm SHA256).Hash
                if ($h1 -ne $h2) { $difHash += $rel }
            }
            catch {
                $difHash += "$rel (sin comprobar)"
                Escribir-Log "No se pudo calcular el hash de ${rel}: $($_.Exception.Message)"
            }
        }
        if ($difHash.Count -gt 0) {
            $notas += "Hash distinto o sin comprobar: $($difHash -join ', ')"
            $codigo = [Math]::Max($codigo, 1)
            Escribir-Log "ADVERTENCIA: hash distinto o sin comprobar en: $($difHash -join ', ')"
        }
        else { Escribir-Log 'Hash SHA256 de las bases .FDB: iguales en origen y copia.' }
    }

    # 5. Rotacion: conservar las ultimas N copias (solo carpetas con nombre de fecha), si la copia fue buena.
    $viejas = @(Get-ChildItem -LiteralPath $DestinoRaiz -Directory |
        Where-Object { $_.Name -match '^\d{4}-\d{2}-\d{2}_\d{4}' } |
        Sort-Object Name -Descending | Select-Object -Skip $Copias)
    foreach ($v in $viejas) {
        Escribir-Log "Elimino la copia antigua: $($v.Name)"
        Remove-Item -LiteralPath $v.FullName -Recurse -Force
    }
}
catch {
    if ($codigo -eq 0) { $codigo = 4 }
    Escribir-Log "ERROR: $($_.Exception.Message)"
    $notas += $_.Exception.Message
}

$resultado = switch ($codigo) { 0 { 'OK' } 1 { 'ADVERTENCIA' } default { 'ERROR' } }
Escribir-Log "RESULTADO: $resultado (codigo $codigo)"
if (-not (Test-Path -LiteralPath $resumenCsv)) {
    Add-Content -Path $resumenCsv -Value 'Fecha;Nombre;Resultado;Archivos;MiB;Duracion_s;Carpeta;Notas' -Encoding UTF8
}
$fila = '{0};{1};{2};{3};{4};{5};{6};{7}' -f $inicio.ToString('yyyy-MM-dd HH:mm'), $Nombre, $resultado, $nArchivos,
    [math]::Round($tamano / 1MB, 1), [int]((Get-Date) - $inicio).TotalSeconds, $carpetaFinal, ($notas -join ' | ')
Add-Content -Path $resumenCsv -Value $fila -Encoding UTF8
exit $codigo
