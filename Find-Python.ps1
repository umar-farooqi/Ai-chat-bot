# Returns a real Python 3.10+ executable, ignoring Windows Store aliases.
function Find-UsablePython {
    $candidates = @()
    $launcher = Get-Command py.exe -ErrorAction SilentlyContinue
    if ($launcher) {
        try {
            $candidate = & $launcher.Source -3 -c 'import sys; print(sys.executable) if sys.version_info >= (3,10) else exit(1)' 2>$null
            if ($LASTEXITCODE -eq 0 -and $candidate) { $candidates += [string]($candidate | Select-Object -Last 1) }
        } catch {}
    }
    $python = Get-Command python.exe -ErrorAction SilentlyContinue
    if ($python -and $python.Source -notlike '*\WindowsApps\*') { $candidates += $python.Source }
    $root = Join-Path $env:LOCALAPPDATA 'Programs\Python'
    if (Test-Path $root) {
        $candidates += Get-ChildItem -Path $root -Filter python.exe -Recurse -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName
    }
    foreach ($candidate in $candidates) {
        if (-not $candidate -or -not (Test-Path -LiteralPath $candidate)) { continue }
        try {
            $check = & $candidate -c 'import sys; print(sys.executable); sys.exit(0 if sys.version_info >= (3,10) else 1)' 2>$null
            if ($LASTEXITCODE -eq 0 -and $check) { return [string]($check | Select-Object -Last 1) }
        } catch {}
    }
    return $null
}
function Get-OrInstallPython {
    $python = Find-UsablePython
    if ($python) { return $python }
    Write-Host 'Python 3.10+ is required for the source-based install.' -ForegroundColor Yellow
    Write-Host 'OREX can install Python 3.12 from the official Windows package via winget.'
    $answer = Read-Host 'Download and install Python now? (Y/N)'
    if ($answer -notmatch '^[Yy]$') { throw 'Please install Python 3.10+ from https://www.python.org/downloads/windows/ and run the installer again.' }
    $winget = Get-Command winget.exe -ErrorAction SilentlyContinue
    if (-not $winget) { throw 'winget is unavailable. Install Python 3.12 from https://www.python.org/downloads/windows/ then rerun Install-OREX.cmd.' }
    & $winget.Source install --id Python.Python.3.12 --exact --scope user --accept-package-agreements --accept-source-agreements | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'Python install failed. Install Python manually from python.org and retry.' }
    $python = Find-UsablePython
    if (-not $python) { throw 'Python was installed but could not be located. Close this window and run Install-OREX.cmd again.' }
    return $python
}
