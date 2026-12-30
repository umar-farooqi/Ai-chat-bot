$ErrorActionPreference = 'Stop'
try {
    Set-Location -LiteralPath $PSScriptRoot
    . (Join-Path $PSScriptRoot 'Find-Python.ps1')
    Write-Host '=============================================' -ForegroundColor Magenta
    Write-Host ' OREX AI 1.0 | Personal AI Assistant Setup' -ForegroundColor Magenta
    Write-Host '=============================================' -ForegroundColor Magenta
    Write-Host 'Installs for the current Windows user. Administrator access is not required.'
    Write-Host 'If OREX is already open, use Exit application in its sidebar before continuing.'
    $answer = Read-Host 'Continue installation? (Y/N)'
    if ($answer -notmatch '^[Yy]$') { Write-Host 'Setup cancelled.'; exit 0 }
    $root = Join-Path $env:LOCALAPPDATA 'OREX AI'
    $program = Join-Path $root 'Program'
    $data = Join-Path $root 'Data'
    New-Item -ItemType Directory -Path $program, $data -Force | Out-Null
    $instance = Join-Path $data 'instance.json'
    if (Test-Path -LiteralPath $instance) {
        try {
            $old = Get-Content -LiteralPath $instance -Raw | ConvertFrom-Json
            $port = [int]$old.port
            if ($port -gt 0 -and $port -lt 65536 -and $old.token -match '^[a-f0-9]{64}$') {
                $probe = Invoke-RestMethod -Uri "http://127.0.0.1:$port/api/ping" -Headers @{'X-Orex-Token'=$old.token} -TimeoutSec 2
                if ($probe.ok) { throw 'OREX_RUNNING' }
            }
        } catch { if ($_.Exception.Message -eq 'OREX_RUNNING') { throw 'OREX AI is still running. Exit the application and reinstall.' } }
    }
    $prebuilt = Join-Path $PSScriptRoot 'dist\OREX AI.exe'
    $icon = Join-Path $program 'orex.ico'
    $localIcon = Join-Path $PSScriptRoot 'orex.ico'
    if (Test-Path -LiteralPath $localIcon) { Copy-Item -LiteralPath $localIcon -Destination $icon -Force }
    if (Test-Path -LiteralPath $prebuilt) {
        Write-Host 'Installing the locally built standalone executable...'
        $target = Join-Path $program 'OREX AI.exe'
        Copy-Item -LiteralPath $prebuilt -Destination $target -Force
        $arguments = ''
    } else {
        $python = Get-OrInstallPython
        Write-Host "Using Python: $python"
        foreach ($name in @('orex.py','web','pypdf','docs')) {
            $source = Join-Path $PSScriptRoot $name
            $dest = Join-Path $program $name
            # Replace only known program files. Never delete personal Data.
            if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Recurse -Force }
            Copy-Item -LiteralPath $source -Destination $dest -Recurse -Force
        }
        $pythonw = Join-Path (Split-Path $python -Parent) 'pythonw.exe'
        $target = if (Test-Path -LiteralPath $pythonw) { $pythonw } else { $python }
        $arguments = '"' + (Join-Path $program 'orex.py') + '"'
    }
    $shell = New-Object -ComObject WScript.Shell
    $desktop = [Environment]::GetFolderPath('Desktop')
    $startMenu = [Environment]::GetFolderPath('Programs')
    foreach ($folder in @($desktop,$startMenu)) {
        if ($folder -and (Test-Path -LiteralPath $folder)) {
            $shortcut = $shell.CreateShortcut((Join-Path $folder 'OREX AI.lnk'))
            $shortcut.TargetPath = $target
            $shortcut.Arguments = $arguments
            $shortcut.WorkingDirectory = $program
            $shortcut.Description = 'OREX AI Personal Assistant'
            if (Test-Path -LiteralPath $icon) { $shortcut.IconLocation = "$icon,0" }
            $shortcut.Save()
        }
    }
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'Uninstall-OREX.cmd') -Destination (Join-Path $root 'Uninstall-OREX.cmd') -Force
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'Uninstall-OREX.ps1') -Destination (Join-Path $root 'Uninstall-OREX.ps1') -Force
    Write-Host ''
    Write-Host 'OREX AI installation completed!' -ForegroundColor Green
    Write-Host 'Open OREX AI from your Desktop or Start Menu.'
    Write-Host 'Offline AI: install Ollama and download the model using the command in OREX Settings.'
    Write-Host 'Online AI: enter your own OpenAI API key in Settings.'
    $launch = Read-Host 'Launch OREX now? (Y/N)'
    if ($launch -match '^[Yy]$') {
        if ($arguments) { Start-Process -FilePath $target -ArgumentList $arguments -WorkingDirectory $program }
        else { Start-Process -FilePath $target -WorkingDirectory $program }
    }
    exit 0
} catch { Write-Host ('SETUP ERROR: ' + $_.Exception.Message) -ForegroundColor Red; exit 1 }
