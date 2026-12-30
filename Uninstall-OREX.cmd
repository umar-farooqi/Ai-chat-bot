@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Uninstall-OREX.ps1"
set "RESULT=%errorlevel%"
pause
exit /b %RESULT%
