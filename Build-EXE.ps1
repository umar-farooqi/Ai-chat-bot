$ErrorActionPreference = 'Stop'
try {
    Set-Location -LiteralPath $PSScriptRoot
    . (Join-Path $PSScriptRoot 'Find-Python.ps1')
    Write-Host 'Build a standalone Windows executable for OREX AI.' -ForegroundColor Magenta
    Write-Host 'This uses PyInstaller from PyPI; internet access is needed the first time.'
    $go = Read-Host 'Continue? (Y/N)'
    if ($go -notmatch '^[Yy]$') { exit 0 }
    $python = Get-OrInstallPython
    $venv = Join-Path $PSScriptRoot '.build-venv'
    & $python -m venv $venv
    if ($LASTEXITCODE -ne 0) { throw 'Could not create build virtual environment.' }
    $vp = Join-Path $venv 'Scripts\python.exe'
    & $vp -m pip install --disable-pip-version-check 'pyinstaller>=6.11,<7'
    if ($LASTEXITCODE -ne 0) { throw 'PyInstaller installation failed.' }
    $argsList = @('-m','PyInstaller','--noconfirm','--clean','--onefile','--noconsole','--name','OREX AI','--add-data','web;web','--add-data','docs;docs','--collect-all','pypdf')
    if (Test-Path -LiteralPath 'orex.ico') { $argsList += @('--icon','orex.ico') }
    $argsList += 'orex.py'
    & $vp @argsList
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath 'dist\OREX AI.exe')) { throw 'Executable build did not complete.' }
    Write-Host 'Success: dist\OREX AI.exe' -ForegroundColor Green
    Write-Host 'Run Install-OREX.cmd again to install the new executable and update shortcuts.'
    exit 0
} catch { Write-Host ('BUILD ERROR: ' + $_.Exception.Message) -ForegroundColor Red; exit 1 }
