$ErrorActionPreference = 'Stop'
try {
    $root = Join-Path $env:LOCALAPPDATA 'OREX AI'
    Write-Host 'Close OREX using its Exit application menu before uninstalling.'
    if ((Read-Host 'Remove OREX application and shortcuts? (Y/N)') -notmatch '^[Yy]$') { exit 0 }
    $program = Join-Path $root 'Program'
    if (Test-Path -LiteralPath $program) { Remove-Item -LiteralPath $program -Recurse -Force }
    foreach ($folder in @([Environment]::GetFolderPath('Desktop'),[Environment]::GetFolderPath('Programs'))) {
        if ($folder) { $link = Join-Path $folder 'OREX AI.lnk'; if (Test-Path -LiteralPath $link) { Remove-Item -LiteralPath $link -Force } }
    }
    $data = Join-Path $root 'Data'
    if ((Read-Host 'Also permanently delete chat history, settings, memory and app browser profile? (Y/N)') -match '^[Yy]$') {
        if (Test-Path -LiteralPath $data) { Remove-Item -LiteralPath $data -Recurse -Force }
    } else { Write-Host "Your data was kept at $data" }
    Write-Host 'OREX AI uninstalled. Python and Ollama were not removed.' -ForegroundColor Green
    exit 0
} catch { Write-Host ('UNINSTALL ERROR: ' + $_.Exception.Message) -ForegroundColor Red; exit 1 }
