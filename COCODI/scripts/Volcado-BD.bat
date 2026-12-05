@echo off
rem Volcado-BD.bat
rem Lanza Volcado-BD.ps1 (que debe estar en la misma carpeta) y devuelve su codigo de salida.
rem Sirve para que Iperius lo ejecute en "Otros procesos > Antes de la copia de seguridad".
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Volcado-BD.ps1" %*
exit /b %ERRORLEVEL%
