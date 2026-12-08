<#
Comparar-FDB.ps1
Compara las bases de datos Firebird (.FDB) del origen con las que estan dentro de la ultima copia en zip
(o en la ultima carpeta de copia, si no hay zip). No modifica nada: solo lee y calcula el hash SHA256.

Antes de ejecutarlo, la consola debe tener acceso a la NAS, por ejemplo:
    net use \\FILE-UDTI\respaldos * /user:respaldos
Para que el resultado sea concluyente, nadie debe estar usando el sistema contable.

Codigos de salida: 0 = identicas; 1 = hay diferencias; 2 = resultado no valido (no se pudo leer)
#>
[CmdletBinding()]
param(
    [string]$Origen = '\\192.168.1.10\NSARCII2',
    [string]$Copias = '\\FILE-UDTI\respaldos\NSARCII2'
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Get-HashFlujo($flujo) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($flujo)) -replace '-', '') }
    finally { $sha.Dispose(); $flujo.Close() }
}

try {
    $zip = Get-ChildItem -LiteralPath $Copias -Recurse -File -Filter *.zip -Force | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    $carpeta = $null
    if (-not $zip) { $carpeta = Get-ChildItem -LiteralPath $Copias -Directory -Force | Sort-Object LastWriteTime -Descending | Select-Object -First 1 }
    $fuente = @(Get-ChildItem -LiteralPath $Origen -Recurse -File -Filter *.FDB -Force)
}
catch {
    Write-Host "RESULTADO NO VALIDO: no se pudo leer el origen o la carpeta de copias. $($_.Exception.Message)"
    Write-Host 'Revise el acceso a la NAS (net use) y al equipo de origen.'
    exit 2
}
if ((-not $zip -and -not $carpeta) -or $fuente.Count -eq 0) {
    Write-Host "RESULTADO NO VALIDO: no hay copia que revisar o no hay bases .FDB en el origen ($($fuente.Count))."
    exit 2
}

# Bases dentro de la copia: nombre -> hash y fecha
$enCopia = @{}
if ($zip) {
    Write-Host ('Copia revisada: {0}  ({1:dd/MM/yyyy HH:mm})' -f $zip.FullName, $zip.LastWriteTime)
    $z = [System.IO.Compression.ZipFile]::OpenRead($zip.FullName)
    try {
        foreach ($e in $z.Entries | Where-Object { $_.Name -like '*.FDB' }) {
            $enCopia[$e.Name] = @{ Hash = (Get-HashFlujo $e.Open()); Fecha = $e.LastWriteTime.DateTime }
        }
    }
    finally { $z.Dispose() }
}
else {
    Write-Host ('Copia revisada (carpeta): {0}  ({1:dd/MM/yyyy HH:mm})' -f $carpeta.FullName, $carpeta.LastWriteTime)
    foreach ($f in Get-ChildItem -LiteralPath $carpeta.FullName -Recurse -File -Filter *.FDB -Force) {
        $enCopia[$f.Name] = @{ Hash = (Get-HashFlujo ([System.IO.File]::OpenRead($f.FullName))); Fecha = $f.LastWriteTime }
    }
}

$filas = foreach ($f in $fuente | Sort-Object Name) {
    $hashOrigen = $null
    try { $hashOrigen = Get-HashFlujo ([System.IO.File]::Open($f.FullName, 'Open', 'Read', 'ReadWrite')) } catch { }
    $c = $enCopia[$f.Name]
    [pscustomobject]@{
        Base        = $f.Name
        EnLaCopia   = [bool]$c
        # El formato zip guarda la fecha con precision de 2 segundos.
        MismaFecha  = [bool]($c -and [Math]::Abs(($f.LastWriteTime - $c.Fecha).TotalSeconds) -le 2)
        MismoHash   = if (-not $hashOrigen) { 'NO SE PUDO LEER (en uso)' } else { [bool]($c -and $c.Hash -eq $hashOrigen) }
    }
}
$filas | Format-Table -AutoSize | Out-String | Write-Host
$distintas = @($filas | Where-Object { $_.MismoHash -ne $true })
Write-Host ('Bases en el origen: {0} | en la copia: {1} | con diferencia: {2}' -f $fuente.Count, $enCopia.Count, $distintas.Count)
if ($distintas.Count -eq 0 -and $enCopia.Count -eq $fuente.Count) {
    Write-Host 'RESULTADO: LAS BASES DE LA COPIA SON IDENTICAS AL ORIGEN'
    exit 0
}
Write-Host 'RESULTADO: HAY DIFERENCIAS. Si el sistema estaba en uso, repetir con el sistema cerrado.'
exit 1
