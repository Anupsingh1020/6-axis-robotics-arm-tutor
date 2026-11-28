@echo off
setlocal
cd /d "%~dp0"
set "VENV_DIR=%USERPROFILE%\AxisLab-6AxisTutor"

if not defined USERPROFILE (
    echo USERPROFILE is not defined. Cannot choose a short virtual environment path.
    exit /b 1
)

where py >nul 2>nul
if errorlevel 1 (
    echo Python Launcher was not found. Install Python 3.12 and enable the Python Launcher.
    exit /b 1
)

py -3.12 --version >nul 2>nul
if errorlevel 1 (
    echo Python 3.12 was not found. Install Python 3.12, then run this file again.
    exit /b 1
)

if not exist "%VENV_DIR%\Scripts\python.exe" (
    py -3.12 -m venv "%VENV_DIR%"
    if errorlevel 1 (
        echo Failed to create the Python 3.12 virtual environment.
        exit /b 1
    )
)

call "%VENV_DIR%\Scripts\activate.bat"
if errorlevel 1 (
    echo Failed to activate the virtual environment.
    exit /b 1
)

python -m pip install --upgrade pip
if errorlevel 1 (
    echo Failed to upgrade pip.
    exit /b 1
)

python -m pip install -r requirements.txt
if errorlevel 1 (
    echo Dependency installation failed.
    exit /b 1
)

echo.
echo Setup complete. Run run.bat to start the application.
exit /b 0
