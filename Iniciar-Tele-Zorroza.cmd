@echo off
title Tele Zorroza
setlocal
cd /d "%~dp0"
set "APP_ORIGIN=http://127.0.0.1:3167"
set "LOCAL_DATA=.data"
set "NEXT_TELEMETRY_DISABLED=1"
if defined DATABASE_URL goto missing
if not exist ".data\pg\PG_VERSION" goto missing
if not exist node_modules\.bin\next.cmd call npm ci --ignore-scripts
if errorlevel 1 goto failed
if not exist .next\BUILD_ID call npm run build
if errorlevel 1 goto failed
echo Abre http://127.0.0.1:3167 cuando la aplicacion este lista.
echo Para detener el servidor pulsa Ctrl+C en esta ventana.
call npm run start -- -p 3167
goto end
:missing
echo Usa la carpeta con la base local de Tele Zorroza y sin DATABASE_URL.
goto end
:failed
echo No se pudo iniciar Tele Zorroza. Comprueba Node.js y las dependencias.
:end
pause
