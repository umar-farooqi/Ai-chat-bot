@echo off
setlocal
cd /d "%~dp0"
title OREX AI - Installer
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-OREX.ps1"
set "RESULT=%errorlevel%"
if not "%RESULT%"=="0" echo Installation did not complete. Read the error above.
echo.
pause
exit /b %RESULT%
