@echo off
setlocal
cd /d "%~dp0"
if errorlevel 1 (
    echo ERROR: Could not change to the repository directory. 1>&2
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
    echo ERROR: Virtual environment not found. Run python -m venv .venv and install requirements-dev.txt first. 1>&2
    exit /b 1
)

set "PYTHONPATH=%CD%\src"
".venv\Scripts\python.exe" -m hello_app
exit /b %ERRORLEVEL%
