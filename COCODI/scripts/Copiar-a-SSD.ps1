<#
Copiar-a-SSD.ps1
Copia al SSD externo la ultima version de cada respaldo de la NAS, en una carpeta con la fecha del dia,
y verifica cada archivo con SHA256. No sincroniza ni borra nada en la NAS. En el SSD solo borra sus
propias carpetas semanales cuando hay mas de las que se deben conservar.

Uso normal: conectar el SSD y abrir Copiar-a-SSD.bat.

Codigos de salida: 0 = todo correcto; 1 = copiado, pero hay avisos; 2 = hay errores.
#>
[CmdletBinding()]
param(
    [string]$Origen = '\\192.168.1.64\respaldos',
    [string]$Destino,              # Si se omite: carpeta Respaldos del disco con la etiqueta indicada
    [string]$Etiqueta = 'RESPALDOS-IPPI',  # Etiqueta propia, para no escribir nunca en otro disco
    [int]$Conservar = 12
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

# Lee el archivo directamente del disco, sin la cache de Windows. Con la lectura normal la
# verificacion puede comparar contra la memoria y dar por buena una copia mal grabada.
if (-not ('LecturaDirecta' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.IO;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using Microsoft.Win32.SafeHandles;

public static class LecturaDirecta {
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    static extern SafeFileHandle CreateFileW(string name, uint access, uint share, IntPtr security, uint disposition, uint flags, IntPtr template);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool ReadFile(SafeFileHandle handle, IntPtr buffer, uint count, out uint read, IntPtr overlapped);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr VirtualAlloc(IntPtr address, UIntPtr size, uint type, uint protect);
    [DllImport("kernel32.dll")]
    static extern bool VirtualFree(IntPtr address, UIntPtr size, uint type);

    public static string Sha256(string path) {
        const int size = 1 << 20;
        // GENERIC_READ, FILE_SHARE_READ, OPEN_EXISTING, FILE_FLAG_NO_BUFFERING | SEQUENTIAL_SCAN
        using (SafeFileHandle handle = CreateFileW(path, 0x80000000, 1, IntPtr.Zero, 3, 0x20000000 | 0x08000000, IntPtr.Zero)) {
            if (handle.IsInvalid) throw new IOException("no se pudo abrir " + path + " (error " + Marshal.GetLastWin32Error() + ")");
            IntPtr native = VirtualAlloc(IntPtr.Zero, (UIntPtr)size, 0x3000, 0x04);
            if (native == IntPtr.Zero) throw new IOException("sin memoria para leer");
            try {
                byte[] managed = new byte[size];
                using (SHA256 sha = SHA256.Create()) {
                    while (true) {
                        uint read;
                        if (!ReadFile(handle, native, size, out read, IntPtr.Zero))
                            throw new IOException("error de lectura " + Marshal.GetLastWin32Error() + " en " + path);
                        if (read > 0) {
                            Marshal.Copy(native, managed, 0, (int)read);
                            sha.TransformBlock(managed, 0, (int)read, null, 0);
                        }
                        if (read < size) break;
                    }
                    sha.TransformFinalBlock(managed, 0, 0);
                    return BitConverter.ToString(sha.Hash).Replace("-", "");
                }
            }
            finally { VirtualFree(native, UIntPtr.Zero, 0x8000); }
        }
    }
}
'@
}

# Dias = antiguedad maxima antes de avisar. Copiar = $false solo revisa que la tarea siga corriendo.
$conjuntos = @(
    @{ Nombre = 'NSARCII';             Carpeta = 'NSARCII\NSARCII';                                        Patron = 'NSARCII*.zip';                      Dias = 4; Copiar = $true }
    @{ Nombre = 'NSARCII2';            Carpeta = 'NSARCII2\NSARCII2';                                      Patron = 'NSARCII2*.zip';                     Dias = 4; Copiar = $true }
    @{ Nombre = 'NSARCII90-140';       Carpeta = 'NSARCII90-140\NSARCII90-140';                            Patron = 'NSARCII90-140*.zip';                Dias = 8; Copiar = $true }
    @{ Nombre = 'SIG-BD';              Carpeta = 'SIG_IN-TI\BD\SIG-IN-TI-BD\C\respaldos\BD';               Patron = 'bd_*.sql';                          Dias = 4; Copiar = $true }
    @{ Nombre = 'SIG-Codigo';          Carpeta = 'SIG_IN-TI\Codigo\SIG-IN-TI-Codigo';                      Patron = 'SIG-IN-TI-Codigo*.zip';             Dias = 8; Copiar = $true }
    @{ Nombre = 'SIG-Multimedia';      Carpeta = 'SIG_IN-TI\Multimedia\SIG-IN-TI-Multimedia';              Patron = 'SIG-IN-TI-Multimedia*.zip';         Dias = 4; Copiar = $true }
    @{ Nombre = 'SIG-Multimedia-Sem';  Carpeta = 'SIG_IN-TI\Multimedia\SIG-IN-TI-Multimedia-Semanal';      Patron = 'SIG-IN-TI-Multimedia-Semanal*.zip'; Dias = 8; Copiar = $false }
    @{ Nombre = 'SIG-XAMPP';           Carpeta = 'SIG_IN-TI\XAMPP\SIG-IN-TI-XAMPP';                        Patron = 'SIG-IN-TI-XAMPP*.zip';              Dias = 8; Copiar = $true }
    @{ Nombre = 'SIG-Config';          Carpeta = 'SIG_IN-TI\Config\SIG-IN-TI-Config';                      Patron = 'SIG-IN-TI-Config*.zip';             Dias = 8; Copiar = $true }
)

$lineas = New-Object System.Collections.Generic.List[string]
$avisos = 0
$errores = 0
$copiados = 0
[long]$bytes = 0

function Add-Linea([string]$Texto, [string]$Color = 'Gray') {
    $script:lineas.Add($Texto)
    Write-Host $Texto -ForegroundColor $Color
}
function Add-Aviso([string]$Texto) { $script:avisos++; Add-Linea "[AVISO] $Texto" 'Yellow' }
function Add-Falla([string]$Texto) { $script:errores++; Add-Linea "[ERROR] $Texto" 'Red' }

function Copy-ConHash($Archivo, [string]$CarpetaDestino) {
    New-Item -ItemType Directory -Force -Path $CarpetaDestino | Out-Null
    $final = Join-Path $CarpetaDestino $Archivo.Name
    Copy-Item -LiteralPath $Archivo.FullName -Destination $final -Force
    $a = (Get-FileHash -LiteralPath $Archivo.FullName -Algorithm SHA256).Hash
    $b = [LecturaDirecta]::Sha256($final)
    if ($a -ne $b) {
        Remove-Item -LiteralPath $final -Force
        throw 'la copia no quedo identica al original (se descarto)'
    }
    return [pscustomobject]@{ Ruta = $final; SHA256 = $a }   # SHA256 = la del original en la NAS
}

function Test-Contenido([string]$Ruta) {
    if ($Ruta -like '*.zip') {
        $z = [System.IO.Compression.ZipFile]::OpenRead($Ruta)
        try { if ($z.Entries.Count -eq 0) { throw 'el zip esta vacio' } }
        finally { $z.Dispose() }
    }
    elseif ($Ruta -like '*.sql') {
        if (-not (@(Get-Content -LiteralPath $Ruta -Tail 5) -match 'Dump completed')) {
            throw 'el volcado de la base de datos esta incompleto'
        }
    }
}

$hoy = Get-Date

if (-not (Test-Path -LiteralPath $Origen)) {
    Write-Host "[ERROR] No hay acceso a $Origen." -ForegroundColor Red
    Write-Host 'Abra la unidad de la NAS en el Explorador de archivos y vuelva a intentar.'
    exit 2
}
if (-not $Destino) {
    $discos = @(Get-CimInstance Win32_LogicalDisk -Filter "VolumeName='$Etiqueta'")
    if ($discos.Count -ne 1) {
        Write-Host "[ERROR] No se encontro el SSD (disco con la etiqueta '$Etiqueta'). Conectelo y vuelva a intentar." -ForegroundColor Red
        exit 2
    }
    $Destino = Join-Path ($discos[0].DeviceID + '\') 'Respaldos'
}
$semana = Join-Path $Destino ('semanal\' + $hoy.ToString('yyyy-MM-dd'))

Add-Linea ('Copia al SSD del {0:dd/MM/yyyy HH:mm}  ->  {1}' -f $hoy, $semana) 'White'
Add-Linea 'No desconecte el SSD hasta que aparezca el resultado. Puede tardar 20 minutos o mas.'

# Antes de copiar: comprobar que el SSD conserva lo que se grabo la vez anterior.
$raizSemanal = Join-Path $Destino 'semanal'
if (Test-Path -LiteralPath $raizSemanal) {
    $anterior = Get-ChildItem -LiteralPath $raizSemanal -Directory |
        Where-Object { $_.Name -match '^\d{4}-\d{2}-\d{2}$' -and $_.Name -ne $hoy.ToString('yyyy-MM-dd') -and
            (Test-Path -LiteralPath (Join-Path $_.FullName 'verificacion.csv')) } |
        Sort-Object Name -Descending | Select-Object -First 1
    if ($anterior) {
        $malos = 0
        $filas = @(Import-Csv -LiteralPath (Join-Path $anterior.FullName 'verificacion.csv'))
        foreach ($fila in $filas) {
            try {
                if ([LecturaDirecta]::Sha256((Join-Path $anterior.FullName $fila.Archivo)) -ne $fila.SHA256) { $malos++ }
            }
            catch { $malos++ }
        }
        if ($malos) { Add-Falla "$malos de $($filas.Count) archivos de la copia del $($anterior.Name) ya no coinciden o no estan. No confie en este disco." }
        else { Add-Linea "[ OK  ] La copia del $($anterior.Name) sigue intacta ($($filas.Count) archivos)" 'Green' }
    }
}
$manifiesto = New-Object System.Collections.Generic.List[object]

foreach ($c in $conjuntos) {
    try {
        $u = Get-ChildItem -LiteralPath (Join-Path $Origen $c.Carpeta) -File -Filter $c.Patron -Force |
            Sort-Object LastWriteTime -Descending | Select-Object -First 1
        if (-not $u) { Add-Falla "$($c.Nombre): no hay ninguna copia en la NAS"; continue }

        if ($c.Copiar) {
            $copia = Copy-ConHash $u (Join-Path $semana $c.Nombre)
            # Una copia que no pasa la revision no se deja en el SSD: pareceria buena.
            try { Test-Contenido $copia.Ruta }
            catch { Remove-Item -LiteralPath $copia.Ruta -Force; throw }
            $manifiesto.Add([pscustomobject]@{ Archivo = "$($c.Nombre)\$($u.Name)"; SHA256 = $copia.SHA256 })
            $copiados++
            $bytes += $u.Length
            Add-Linea ('[ OK  ] {0,-20} del {1:dd/MM HH:mm}  {2,9:N1} MB' -f $c.Nombre, $u.LastWriteTime, ($u.Length / 1MB)) 'Green'
        }
        $dias = ($hoy - $u.LastWriteTime).TotalDays
        if ($dias -gt $c.Dias) {
            Add-Aviso ('{0}: la ultima copia en la NAS es del {1:dd/MM}, hace {2:N0} dias. Revise la tarea en Iperius.' -f $c.Nombre, $u.LastWriteTime, $dias)
        }
    }
    catch { Add-Falla "$($c.Nombre): $($_.Exception.Message)" }
}

if ($manifiesto.Count) {
    $manifiesto | Export-Csv -LiteralPath (Join-Path $semana 'verificacion.csv') -NoTypeInformation -Encoding UTF8
}

# Copias fijas anuales: solo se agregan; nunca se sobrescriben ni se borran.
$anualOrigen = Join-Path $Origen 'NSARCII90-140-anual'
$anualDestino = Join-Path $Destino 'anual\NSARCII90-140'
$nuevos = 0
$yaEstaban = 0
if (Test-Path -LiteralPath $anualOrigen) {
    foreach ($f in Get-ChildItem -LiteralPath $anualOrigen -Recurse -File -Force) {
        $rel = $f.FullName.Substring($anualOrigen.Length + 1)
        try {
            $final = Join-Path $anualDestino $rel
            if (Test-Path -LiteralPath $final) {
                if ((Get-FileHash -LiteralPath $f.FullName).Hash -eq [LecturaDirecta]::Sha256($final)) { $yaEstaban++ }
                else { Add-Aviso "copia anual: $rel es distinto en la NAS y en el SSD; no se sobrescribe. Revisar." }
            }
            else {
                $null = Copy-ConHash $f (Split-Path $final -Parent)
                $nuevos++
                $bytes += $f.Length
            }
        }
        catch { Add-Falla "copia anual $rel : $($_.Exception.Message)" }
    }
    Add-Linea "[ OK  ] Copias anuales: $nuevos archivos nuevos, $yaEstaban ya estaban y coinciden" 'Green'
}
else { Add-Aviso 'No se encontro la carpeta de copias anuales en la NAS' }

# Rotacion: solo si no hubo errores, y solo carpetas con nombre de fecha creadas por este script.
if ($errores -eq 0) {
    $viejas = @(Get-ChildItem -LiteralPath (Join-Path $Destino 'semanal') -Directory |
        Where-Object { $_.Name -match '^\d{4}-\d{2}-\d{2}$' } |
        Sort-Object Name -Descending | Select-Object -Skip $Conservar)
    foreach ($v in $viejas) {
        Remove-Item -LiteralPath $v.FullName -Recurse -Force
        Add-Linea "Se borro la copia semanal $($v.Name) (se conservan $Conservar)"
    }
}

$resultado = if ($errores) { 'ERROR' } elseif ($avisos) { 'AVISOS' } else { 'OK' }
Add-Linea ''
Add-Linea ('RESULTADO: {0} | copiados {1:N1} MB | avisos: {2} | errores: {3} | duracion: {4:N0} min' -f `
        $resultado, ($bytes / 1MB), $avisos, $errores, ((Get-Date) - $hoy).TotalMinutes) 'White'
Add-Linea 'Expulse el SSD antes de desconectarlo y guardelo en su lugar.'

$logs = Join-Path $Destino 'logs'
New-Item -ItemType Directory -Force -Path $logs | Out-Null
$lineas | Set-Content -LiteralPath (Join-Path $logs ('copia_{0:yyyy-MM-dd_HHmm}.txt' -f $hoy)) -Encoding UTF8
[pscustomobject]@{
    Fecha = $hoy.ToString('yyyy-MM-dd HH:mm'); Resultado = $resultado; Conjuntos = $copiados
    MB = [Math]::Round($bytes / 1MB, 1); Avisos = $avisos; Errores = $errores
} | Export-Csv -LiteralPath (Join-Path $logs 'resumen_ssd.csv') -Append -NoTypeInformation -Encoding UTF8

if ($errores) { exit 2 }
if ($avisos) { exit 1 }
exit 0
