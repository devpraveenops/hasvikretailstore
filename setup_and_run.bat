@echo off
setlocal
cd /d "%~dp0"

where python >nul 2>nul
if errorlevel 1 (
    echo ERROR: Python was not found on PATH.
    goto :fail
)

if not exist ".venv\Scripts\python.exe" (
    python -m venv .venv || goto :fail
)
call ".venv\Scripts\activate.bat" || goto :fail

python -m pip install --upgrade pip || goto :fail

if not exist "requirements.txt" (
    echo ERROR: requirements.txt not found in %~dp0
    goto :fail
)
pip install -r requirements.txt || goto :fail

if exist "retail_manager\__Init__.py" (
    if not exist "retail_manager\__init__.py" (
        ren "retail_manager\__Init__.py" "__init__.py"
    )
)

if not exist "retail_manager\__init__.py" (
    echo ERROR: Missing retail_manager\__init__.py in %~dp0
    dir /b /s retail_manager* 2>nul
    goto :fail
)

set "PYTHONPATH=%~dp0"
python run_app.py || goto :fail

endlocal
pause
exit /b 0

:fail
echo.
echo Setup or launch failed. Check the messages above.
pause
exit /b 1
