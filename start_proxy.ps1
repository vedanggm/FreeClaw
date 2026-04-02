$ErrorActionPreference = "Stop"

# Navigate to the script's directory cleanly
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir

$VenvDir = Join-Path $ScriptDir "venv"
$PythonExe = Join-Path $VenvDir "Scripts\python.exe"
$PipExe = Join-Path $VenvDir "Scripts\pip.exe"
$LitellmExe = Join-Path $VenvDir "Scripts\litellm.exe"

# 1. Ensure virtual environment exists
if (-not (Test-Path $PythonExe)) {
    Write-Host "Virtual environment not found! Creating venv..." -ForegroundColor Yellow
    python -m venv $VenvDir
}

# 2. Check if litellm executable exists, install if missing
if (-not (Test-Path $LitellmExe)) {
    Write-Host "litellm executable is missing in the virtual environment. Auto-installing litellm[proxy]..." -ForegroundColor Yellow
    & $PipExe install "litellm[proxy]" uvicorn
}

# 3. Final Fallback Verification
if (-not (Test-Path $LitellmExe)) {
    Write-Host "CRITICAL ERROR: Failed to install or locate litellm at $LitellmExe. Please check your internet connection and python setup." -ForegroundColor Red
    exit 1
}

# Source the activation script so the terminal context gets the PATH (good practice)
$ActivateScript = Join-Path $VenvDir "Scripts\Activate.ps1"
if (Test-Path $ActivateScript) {
    . $ActivateScript
}

# 4. Start proxy using the exact correct CLI command via the direct venv executable
Write-Host "Starting litellm proxy on port 4000... Keep this window open." -ForegroundColor Green
try {
    & $LitellmExe --config config.yaml --port 4000
} catch {
    Write-Host "Failed to start proxy: $_" -ForegroundColor Red
}
