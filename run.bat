@echo off
setlocal
cd /d "%~dp0"
set "VENV_DIR=%USERPROFILE%\AxisLab-6AxisTutor"

if not exist "%VENV_DIR%\Scripts\activate.bat" (
    echo Virtual environment not found. Run setup.bat first.
    exit /b 1
)

call "%VENV_DIR%\Scripts\activate.bat"
if errorlevel 1 (
    echo Failed to activate the virtual environment.
    exit /b 1
)

python -m streamlit run app.py
exit /b %errorlevel%
