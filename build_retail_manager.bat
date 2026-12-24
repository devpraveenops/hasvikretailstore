@echo off
setlocal
cd /d "%~dp0"

set "PY_EXE=python"
if exist ".venv\Scripts\python.exe" set "PY_EXE=%~dp0.venv\Scripts\python.exe"

echo [1/3] Checking PyInstaller...
"%PY_EXE%" -m PyInstaller --version >nul 2>nul
if errorlevel 1 (
    echo Installing build dependencies...
    "%PY_EXE%" -m pip install --upgrade pip pyinstaller customtkinter packaging reportlab || goto :fail
)

echo [2/3] Building RetailManagerPro.exe with icon and bundled assets...
if exist "RetailManagerPro.spec" (
    "%PY_EXE%" -m PyInstaller --noconfirm --clean RetailManagerPro.spec || goto :fail
) else (
    "%PY_EXE%" -m PyInstaller --noconfirm --onefile --windowed --collect-all customtkinter --icon "assets\app.ico" --add-data "assets\app.ico;assets" --add-data "assets\app.png;assets" --name RetailManagerPro --paths . run_app.py || goto :fail
)

echo [3/3] Refreshing Windows Explorer icon cache...
ie4uinit.exe -show >nul 2>nul

echo.
echo Build complete! Output: %~dp0dist\RetailManagerPro.exe
pause
exit /b 0

:fail
echo.
echo ERROR: PyInstaller build failed.
pause
exit /b 1
