# PowerShell script to setup SundAI Python backend virtual environment
Write-Host "Setting up SundAI Python backend virtual environment..." -ForegroundColor Cyan

# Navigate to backend directory
Set-Location -Path "backend" -ErrorAction SilentlyContinue
if (-not $?) {
    Write-Host "Error: backend directory not found!" -ForegroundColor Red
    exit 1
}

# Create virtual environment if it doesn't exist
if (-not (Test-Path "venv")) {
    Write-Host "Creating virtual environment..." -ForegroundColor Yellow
    python -m venv venv
    if (-not $?) {
        Write-Host "Error: Failed to create virtual environment!" -ForegroundColor Red
        Write-Host "Make sure Python is installed and in your PATH." -ForegroundColor Yellow
        exit 1
    }
} else {
    Write-Host "Virtual environment already exists." -ForegroundColor Green
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
if (Test-Path "venv\Scripts\Activate.ps1") {
    & .\venv\Scripts\Activate.ps1
} elseif (Test-Path "venv\Scripts\activate.bat") {
    # Fallback to batch file if PowerShell script is blocked
    Write-Host "Using batch file activation (PowerShell execution policy may be restricted)" -ForegroundColor Yellow
    cmd /c "venv\Scripts\activate.bat"
}

# Upgrade pip
Write-Host "Upgrading pip..." -ForegroundColor Yellow
python -m pip install --upgrade pip

# Install dependencies
Write-Host "Installing dependencies..." -ForegroundColor Yellow
pip install -r requirements.txt

if ($?) {
    Write-Host ""
    Write-Host "Virtual environment setup complete!" -ForegroundColor Green
    Write-Host ""
    Write-Host "To activate the virtual environment in the future, run:" -ForegroundColor Cyan
    Write-Host "  cd backend" -ForegroundColor White
    Write-Host "  .\venv\Scripts\Activate.ps1" -ForegroundColor White
    Write-Host ""
    Write-Host "Or if PowerShell blocks scripts, use:" -ForegroundColor Yellow
    Write-Host "  venv\Scripts\activate.bat" -ForegroundColor White
    Write-Host ""
    Write-Host "To start the backend server:" -ForegroundColor Cyan
    Write-Host "  python app.py" -ForegroundColor White
} else {
    Write-Host "Error: Failed to install dependencies!" -ForegroundColor Red
    exit 1
}














