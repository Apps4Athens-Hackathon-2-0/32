@echo off
echo Setting up SundAI Python backend virtual environment...
cd backend
if not exist venv (
    echo Creating virtual environment...
    python -m venv venv
    if errorlevel 1 (
        echo Error: Failed to create virtual environment!
        echo Make sure Python is installed and in your PATH.
        pause
        exit /b 1
    )
) else (
    echo Virtual environment already exists.
)
echo.
echo Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo Error: Failed to activate virtual environment!
    pause
    exit /b 1
)
echo.
echo Upgrading pip...
python -m pip install --upgrade pip
echo.
echo Installing dependencies...
pip install -r requirements.txt
if errorlevel 1 (
    echo Error: Failed to install dependencies!
    pause
    exit /b 1
)
echo.
echo Virtual environment setup complete!
echo.
echo To activate the virtual environment, run:
echo   cd backend
echo   venv\Scripts\activate.bat
echo.
echo To start the backend server:
echo   python app.py
echo.
pause

