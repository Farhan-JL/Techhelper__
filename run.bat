@echo off
title TechHelper Web Server
color 0b

echo ===================================================
echo             Starting TechHelper Web Server
echo ===================================================
echo.

cd /d "%~dp0"

echo Project Directory: %CD%
echo.

:: ---------------------------------------------------------------
:: Python environment (env)
:: Rebuilt automatically if it is missing or was made on another PC,
:: and packages from requirements.txt are installed on first run.
:: ---------------------------------------------------------------
set "VENV_PY=env\Scripts\python.exe"

if not exist "%VENV_PY%" goto :make_env
"%VENV_PY%" -c "import sys" >nul 2>nul
if errorlevel 1 goto :make_env
goto :check_packages

:make_env
echo [INFO] Setting up the Python environment (env)...
set "PY_CMD="
where py >nul 2>nul && set "PY_CMD=py -3"
if not defined PY_CMD where python >nul 2>nul && set "PY_CMD=python"
if not defined PY_CMD goto :no_python
%PY_CMD% -m venv --clear env
if errorlevel 1 goto :no_python

:check_packages
"%VENV_PY%" -c "import django, PIL, docx, pymupdf" >nul 2>nul
if not errorlevel 1 goto :start_servers
echo [INFO] Installing required packages (first run only, needs internet)...
"%VENV_PY%" -m pip install -r requirements.txt
if errorlevel 1 goto :install_failed

:start_servers
:: Start the PHP "Ask AI" service (Gemini) in its own minimized window
if exist "ai_service\start.bat" (
    echo [INFO] Starting Ask AI service on http://127.0.0.1:8001
    start "TechHelper AI Service" /min "%~dp0ai_service\start.bat"
)

:: Automatically open browser after 2 seconds
start "" cmd /c "timeout /t 2 /nobreak >nul & start http://127.0.0.1:8000/"

echo [INFO] Running with project virtual environment
"%VENV_PY%" manage.py runserver 127.0.0.1:8000
goto :done

:install_failed
echo.
echo [ERROR] Could not install the required packages.
echo Check your internet connection and run this file again.
echo.
goto :done

:no_python
echo.
echo [ERROR] Could not start the server!
echo Please install Python 3.12 or newer from https://www.python.org/downloads/
echo (tick "Add python.exe to PATH" during setup), then run this file again.
echo.

:done
pause
