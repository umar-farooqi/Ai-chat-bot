@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0dist\OREX AI.exe" (
    start "" "%~dp0dist\OREX AI.exe"
    exit /b 0
)
where py.exe >nul 2>&1
if not errorlevel 1 (
    py -3 "%~dp0orex.py"
    exit /b %errorlevel%
)
python "%~dp0orex.py"
