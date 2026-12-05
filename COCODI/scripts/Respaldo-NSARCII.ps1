<#
Respaldo-NSARCII.ps1
Ejecuta, una despues de otra, las copias de:
  1. NSARCII2: programa y bases de datos Firebird (.FDB). Se hace primero porque es lo critico;
     comprueba que las bases no esten en uso y compara su hash con el de la copia.
  2. NSARCII: programa y reportes.
Las copias se guardan en carpetas con fecha dentro de \\FILE-UDTI\respaldos\NSARCII2 y \\FILE-UDTI\respaldos\NSARCII,
y se conservan las ultimas 60 de cada una. Registros en C:\Respaldos\logs.

Se ejecuta desde el Programador de tareas de Windows (lunes a viernes, 18:10).
Devuelve el peor codigo de salida de las dos copias (0 = OK, 1 = advertencia, 2 o mas = error).
#>
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path

$trabajos = @(
    @{ Nombre = 'NSARCII2'; Origen = '\\192.168.1.10\NSARCII2'; Destino = '\\FILE-UDTI\respaldos\NSARCII2'; Fdb = $true },
    @{ Nombre = 'NSARCII';  Origen = '\\192.168.1.10\NSARCII';  Destino = '\\FILE-UDTI\respaldos\NSARCII';  Fdb = $false }
)

$peor = 0
foreach ($t in $trabajos) {
    if ($t.Fdb) {
        & "$dir\Respaldo-Carpeta.ps1" -Nombre $t.Nombre -Origen $t.Origen -DestinoRaiz $t.Destino -Copias 60 -VerificarFdb
    }
    else {
        & "$dir\Respaldo-Carpeta.ps1" -Nombre $t.Nombre -Origen $t.Origen -DestinoRaiz $t.Destino -Copias 60
    }
    $peor = [Math]::Max($peor, $LASTEXITCODE)
}
exit $peor
