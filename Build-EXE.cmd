@echo off
setlocal
cd /d "%~dp0"
title OREX AI - Build Windows EXE
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Build-EXE.ps1"
set "RESULT=%errorlevel%"
echo.
pause
exit /b %RESULT%
