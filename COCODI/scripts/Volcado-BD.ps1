<#
Volcado-BD.ps1
Hace un volcado completo (mysqldump --databases) de las bases de datos del SIG IN-TI (XAMPP / MariaDB)
a una carpeta local con fecha y comprueba que quedo completo.

Por omision respalda todas las bases de datos de usuario (las que devuelve SHOW DATABASES, sin
information_schema, performance_schema, mysql ni sys). La base de sistema "mysql" no se vuelca porque en este
servidor tiene tablas InnoDB danadas (por ejemplo mysql.slave_master_info) y mysqldump --all-databases falla.
Se puede indicar la lista de bases con -Bases.

Pensado para correr ANTES de la tarea de Iperius que copia esa carpeta a la NAS
(Iperius > Otros procesos > Antes de la copia de seguridad), o desde el Programador de tareas de Windows.

No contiene contrasenas: usa un archivo de opciones (--defaults-extra-file) con permisos restringidos,
por ejemplo C:\Respaldos\config\respaldo-bd.cnf con este contenido (la primera linea debe ser [client]):
    [client]
    user=respaldo_bd
    password=LA_CONTRASENA
    host=localhost

Codigos de salida:
  0 = OK
  1 = advertencia (no se pudieron borrar volcados locales antiguos)
  2 = falta mysqldump, el cliente mysql o el archivo de opciones
  4 = no se pudo listar las bases, o el volcado fallo o quedo incompleto
#>
[CmdletBinding()]
param(
    [string]$MysqlDump = 'C:\xampp\mysql\bin\mysqldump.exe',
    [string]$MysqlCliente = 'C:\xampp\mysql\bin\mysql.exe',
    [string]$ArchivoOpciones = 'C:\Respaldos\config\respaldo-bd.cnf',
    [string]$Destino = 'C:\Respaldos\BD',
    [string[]]$Bases = @(),
    [int]$DiasLocales = 14,
    [string]$LogDir = 'C:\Respaldos\logs',
    [string]$Marca = ''
)

$ErrorActionPreference = 'Stop'
# Con "powershell -File" una lista llega como un solo texto: se separa por comas.
$Bases = @($Bases | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
$inicio = Get-Date
if ($Marca -eq '') { $Marca = $inicio.ToString('yyyy-MM-dd_HHmm') }
New-Item -ItemType Directory -Force -Path $LogDir, $Destino | Out-Null
$log = Join-Path $LogDir ('BD-SIG-IN-TI_{0}.log' -f $Marca)
$resumenCsv = Join-Path $LogDir 'resumen_respaldos.csv'

function Escribir-Log([string]$Mensaje) {
    $linea = '{0:yyyy-MM-dd HH:mm:ss}  {1}' -f (Get-Date), $Mensaje
    Add-Content -Path $log -Value $linea -Encoding UTF8
    Write-Host $linea
}

$codigo = 0
$notas = @()
$archivo = ''
$tamano = 0

try {
    Escribir-Log "Inicio del volcado de la base de datos. Destino: $Destino"
    if (-not (Test-Path -LiteralPath $MysqlDump)) { $codigo = 2; throw "No se encuentra mysqldump: $MysqlDump" }
    if (-not (Test-Path -LiteralPath $MysqlCliente)) { $codigo = 2; throw "No se encuentra el cliente mysql: $MysqlCliente" }
    if (-not (Test-Path -LiteralPath $ArchivoOpciones)) { $codigo = 2; throw "No se encuentra el archivo de opciones: $ArchivoOpciones" }

    # 1. Lista de bases de datos a respaldar.
    if ($Bases.Count -eq 0) {
        $errTmp = Join-Path $LogDir ('mysql_err_{0}.tmp' -f $Marca)
        $ErrorActionPreference = 'Continue'
        $lista = & $MysqlCliente "--defaults-extra-file=$ArchivoOpciones" '-N' '-B' '-e' 'SHOW DATABASES' 2>$errTmp
        $rcLista = $LASTEXITCODE
        $ErrorActionPreference = 'Stop'
        if ($rcLista -ne 0) {
            $detalle = ''
            if (Test-Path -LiteralPath $errTmp) { $detalle = ('' + (Get-Content -LiteralPath $errTmp -Raw)).Trim() }
            $codigo = 4; throw "No se pudo listar las bases de datos (codigo $rcLista). $detalle"
        }
        Remove-Item -LiteralPath $errTmp -Force -ErrorAction SilentlyContinue
        $Bases = @($lista | ForEach-Object { "$_".Trim() } | Where-Object { $_ -ne '' -and $_ -notmatch '^(information_schema|performance_schema|mysql|sys)$' })
    }
    if ($Bases.Count -eq 0) { $codigo = 4; throw 'No hay bases de datos de usuario para respaldar' }
    Escribir-Log ('Bases a respaldar ({0}): {1}' -f $Bases.Count, ($Bases -join ', '))

    # 2. Volcado.
    $archivo = Join-Path $Destino ('bd_{0}.sql' -f $Marca)
    $argumentos = @("--defaults-extra-file=$ArchivoOpciones", '--lock-all-tables', '--routines', '--events', "--result-file=$archivo", '--databases') + $Bases

    # mysqldump escribe avisos por la salida de errores; con 'Stop' PowerShell los trataria como error fatal.
    $ErrorActionPreference = 'Continue'
    $salida = & $MysqlDump @argumentos 2>&1
    $rc = $LASTEXITCODE
    $ErrorActionPreference = 'Stop'
    foreach ($l in @($salida)) { if ("$l".Trim() -ne '') { Escribir-Log "mysqldump: $l" } }
    if ($rc -ne 0) { $codigo = 4; throw "mysqldump termino con codigo $rc" }

    # 3. Comprobar que el volcado quedo completo.
    if (-not (Test-Path -LiteralPath $archivo)) { $codigo = 4; throw 'No se creo el archivo del volcado' }
    $tamano = (Get-Item -LiteralPath $archivo).Length
    if ($tamano -lt 1024) { $codigo = 4; throw "El volcado es demasiado pequeno ($tamano bytes)" }
    $final = @(Get-Content -LiteralPath $archivo -Tail 5)
    if (-not ($final | Where-Object { $_ -match 'Dump completed' })) { $codigo = 4; throw 'El volcado no termina con la linea "Dump completed": esta incompleto' }
    Escribir-Log ('Volcado completo: {0} ({1:N1} MiB)' -f (Split-Path $archivo -Leaf), ($tamano / 1MB))

    # 4. Conservar solo los ultimos N dias de volcados en esta carpeta local (la NAS conserva los demas).
    try {
        $limite = (Get-Date).AddDays(-$DiasLocales)
        foreach ($v in @(Get-ChildItem -LiteralPath $Destino -File -Filter 'bd_*.sql' | Where-Object { $_.LastWriteTime -lt $limite -and $_.FullName -ne $archivo })) {
            Escribir-Log "Elimino el volcado local antiguo: $($v.Name)"
            Remove-Item -LiteralPath $v.FullName -Force
        }
    }
    catch {
        $notas += 'No se pudieron borrar volcados locales antiguos'
        $codigo = [Math]::Max($codigo, 1)
        Escribir-Log "ADVERTENCIA: $($_.Exception.Message)"
    }
}
catch {
    if ($codigo -eq 0) { $codigo = 4 }
    Escribir-Log "ERROR: $($_.Exception.Message)"
    $notas += $_.Exception.Message
}

# Un volcado que fallo o quedo incompleto no sirve y no debe confundirse con uno bueno (ni copiarse a la NAS).
if ($codigo -ge 4 -and $archivo -ne '' -and (Test-Path -LiteralPath $archivo)) {
    try {
        Remove-Item -LiteralPath $archivo -Force
        Escribir-Log ('Elimino el volcado incompleto: {0}' -f (Split-Path $archivo -Leaf))
        $archivo = ''
        $tamano = 0
    }
    catch { Escribir-Log "No se pudo borrar el volcado incompleto: $($_.Exception.Message)" }
}

$resultado = switch ($codigo) { 0 { 'OK' } 1 { 'ADVERTENCIA' } default { 'ERROR' } }
Escribir-Log "RESULTADO: $resultado (codigo $codigo)"
if (-not (Test-Path -LiteralPath $resumenCsv)) {
    Add-Content -Path $resumenCsv -Value 'Fecha;Nombre;Resultado;Archivos;MiB;Duracion_s;Carpeta;Notas' -Encoding UTF8
}
$fila = '{0};{1};{2};{3};{4};{5};{6};{7}' -f $inicio.ToString('yyyy-MM-dd HH:mm'), 'BD-SIG-IN-TI', $resultado,
    $(if ($tamano -gt 0) { 1 } else { 0 }), [math]::Round($tamano / 1MB, 1), [int]((Get-Date) - $inicio).TotalSeconds,
    $(if ($archivo) { Split-Path $archivo -Leaf } else { '' }), ($notas -join ' | ')
Add-Content -Path $resumenCsv -Value $fila -Encoding UTF8
exit $codigo
