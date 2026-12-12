@echo off
rem ============================================================================
rem  reducir-office.bat
rem  Reduce el peso de archivos de Office (.xlsx .xlsm .docx).
rem
rem  Uso:
rem    - Arrastre archivos o carpetas sobre este .bat, o
rem    - doble clic y escriba la ruta, o
rem    - desde consola:  reducir-office.bat  /copias  o  /reemplazar  seguido de las rutas
rem
rem  /copias      crea "nombre - reducido.ext" junto al original (no lo toca)
rem  /reemplazar  sustituye el original (con respaldo, comprobando que no este abierto)
rem  Sin /copias ni /reemplazar, el programa pregunta.
rem ============================================================================
setlocal
set "AQUI=%~dp0"
chcp 65001 >nul
set "PYTHONUTF8=1"
set "PYTHONIOENCODING=utf-8"
title Reducir peso de archivos de Office

rem --- localizar Python 3 ---
set "PY="
py -3 -c "import sys" >nul 2>&1 && set "PY=py -3"
if defined PY goto :python_ok
python -c "import sys" >nul 2>&1 && set "PY=python"
if defined PY goto :python_ok
echo.
echo No se encontro Python 3 en este equipo.
echo Instalelo desde https://www.python.org/downloads/ (marque "Add python.exe to PATH")
echo y vuelva a ejecutar este archivo.
echo.
pause
exit /b 1

:python_ok
rem --- verificar la libreria de imagenes (Pillow) ---
%PY% -c "import PIL" >nul 2>&1
if not errorlevel 1 goto :libs_ok
echo.
echo Falta la libreria Pillow (necesaria para reducir imagenes).
echo Se instalara junto con openpyxl y python-docx (para verificar los resultados).
choice /c SN /m "Instalar ahora con pip (requiere internet)"
if errorlevel 2 exit /b 1
%PY% -m pip install --user pillow openpyxl python-docx
if errorlevel 1 goto :fallo_pip
goto :libs_ok

:fallo_pip
echo.
echo No se pudo instalar. Pida apoyo para ejecutar:  python -m pip install --user pillow openpyxl python-docx
pause
exit /b 1

:libs_ok
rem --- leer modo y rutas (no se usa %* porque SHIFT no lo actualiza) ---
set "MODO="
if /i "%~1"=="/copias" set "MODO=copias"
if /i "%~1"=="/reemplazar" set "MODO=reemplazar"
if defined MODO shift

set "ARGS="
:tomar
if "%~1"=="" goto :tomadas
set ARGS=%ARGS% "%~1"
shift
goto :tomar

:tomadas
if defined ARGS goto :elegir_modo
echo.
echo Escriba la ruta de una carpeta o de un archivo (o arrastre aqui y presione Enter).
set /p "RUTA=Ruta: "
if not defined RUTA exit /b 1
set ARGS="%RUTA:"=%"

:elegir_modo
if defined MODO goto :ejecutar
echo.
echo  [1] Crear copias "- reducido" junto a cada archivo (no toca los originales) - recomendado
echo  [2] Reemplazar los originales (guarda respaldo antes de cada uno)
choice /c 12 /n /m "Elija 1 o 2: "
if errorlevel 2 (set "MODO=reemplazar") else (set "MODO=copias")

:ejecutar
set "OPC="
if /i "%MODO%"=="reemplazar" goto :confirmar
goto :correr

:confirmar
echo.
echo Se reemplazaran los originales. Antes de cada uno se comprueba que no este abierto,
echo que no haya cambiado, y se guarda un respaldo en Documentos\respaldo-reducir-office.
choice /c SN /m "Continuar"
if errorlevel 2 exit /b 1
set "OPC=--reemplazar"

:correr
echo.
%PY% "%AQUI%reducir_office.py" %OPC% %ARGS%
echo.
pause
endlocal
