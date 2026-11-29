# AI Content Studio - Windows setup
# Run from the AI_Content_Studio project root.
$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "       AI CONTENT STUDIO SETUP" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Confirm the project root
if (-not (Test-Path ".\requirements.txt")) {
    Write-Host "ERROR: requirements.txt was not found." -ForegroundColor Red
    Write-Host "Open the AI_Content_Studio folder in VS Code, then run this script from its terminal."
    exit 1
}

# Check Python
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCmd) {
    Write-Host "ERROR: Python was not found in PATH." -ForegroundColor Red
    Write-Host "Install Python 3.10 or newer from https://www.python.org/downloads/"
    Write-Host "During installation, enable 'Add Python to PATH'."
    exit 1
}

$pythonVersion = & python -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')"
$versionParts = $pythonVersion.Split(".")
$major = [int]$versionParts[0]
$minor = [int]$versionParts[1]

if (($major -lt 3) -or (($major -eq 3) -and ($minor -lt 10))) {
    Write-Host "ERROR: Python 3.10 or newer is required. Detected Python $pythonVersion." -ForegroundColor Red
    exit 1
}

Write-Host "Python detected: $pythonVersion" -ForegroundColor Green

# Create virtual environment if it does not exist
if (-not (Test-Path ".\.venv\Scripts\python.exe")) {
    Write-Host "Creating project virtual environment..."
    & python -m venv .venv
    if ($LASTEXITCODE -ne 0) {
        throw "Could not create the virtual environment."
    }
} else {
    Write-Host "Existing virtual environment found; reusing it." -ForegroundColor Green
}

$venvPython = ".\.venv\Scripts\python.exe"

# Upgrade pip inside the virtual environment
Write-Host ""
Write-Host "Updating pip..."
& $venvPython -m pip install --upgrade pip
if ($LASTEXITCODE -ne 0) {
    throw "Could not update pip."
}

# Install project dependencies
Write-Host ""
Write-Host "Installing dependencies from requirements.txt..."
& $venvPython -m pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    throw "Dependency installation failed."
}

# Verify Pillow
Write-Host ""
Write-Host "Checking installed packages..."
& $venvPython -c "from PIL import Image; print('Pillow is working!')"
if ($LASTEXITCODE -ne 0) {
    throw "Pillow verification failed."
}

# Check FFmpeg (installed separately)
Write-Host ""
$ffmpegCmd = Get-Command ffmpeg -ErrorAction SilentlyContinue
$ffprobeCmd = Get-Command ffprobe -ErrorAction SilentlyContinue

if ($ffmpegCmd -and $ffprobeCmd) {
    Write-Host "FFmpeg and FFprobe detected." -ForegroundColor Green
} else {
    Write-Host "WARNING: FFmpeg and/or FFprobe were not found in PATH." -ForegroundColor Yellow
    Write-Host "Install FFmpeg and add its bin folder to PATH:"
    Write-Host "https://ffmpeg.org/download.html"
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "       SETUP COMPLETED" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "To activate the environment in this terminal, run:"
Write-Host "  .\.venv\Scripts\Activate.ps1" -ForegroundColor Cyan
Write-Host ""
Write-Host "You can now continue developing AI Content Studio."
