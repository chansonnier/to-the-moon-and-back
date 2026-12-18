@echo off
REM Start a local web server for this folder. Windows.
REM
REM   Double-click serve.bat, or:  serve.bat 9000
REM
REM No internet needed. This folder can live anywhere; the script serves
REM whichever directory IT is in, so it cannot be pointed at the wrong place.

setlocal
set "PORT=%~1"
if "%PORT%"=="" set "PORT=8000"
set "DIR=%~dp0"

if not exist "%DIR%index.html" (
  echo ERROR: no index.html next to this script ^(%DIR%^).
  echo Keep serve.bat inside the built folder.
  pause
  exit /b 1
)

where python >nul 2>nul
if errorlevel 1 (
  echo ERROR: Python 3 not found. Install it from python.org,
  echo or if you have Node:  npx serve "%DIR%"
  pause
  exit /b 1
)

echo.
echo   Serving: %DIR%
echo   Open:    http://localhost:%PORT%
echo   Stop:    Ctrl-C
echo.
python -m http.server %PORT% --directory "%DIR%"
