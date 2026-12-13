@echo off
setlocal
cd /d "%~dp0"
if errorlevel 1 (
    echo ERROR: Could not change to the repository directory. 1>&2
    exit /b 1
)

if not exist "build" mkdir "build"
if errorlevel 1 (
    echo ERROR: Could not create the build directory. 1>&2
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
    python -m venv .venv
    if errorlevel 1 (
        echo ERROR: Could not create the virtual environment. 1>&2
        exit /b 1
    )
)

".venv\Scripts\python.exe" -m pip install -r requirements-dev.txt
if errorlevel 1 (
    echo ERROR: Could not install development dependencies. 1>&2
    exit /b 1
)

".venv\Scripts\python.exe" -m pytest --junitxml=build\junit.xml
if errorlevel 1 (
    echo ERROR: pytest failed. 1>&2
    exit /b 1
)

".venv\Scripts\python.exe" -m PyInstaller --clean --noconfirm --onefile --name hello --paths src --specpath build --distpath build\dist --workpath build\work src\hello.py
if errorlevel 1 (
    echo ERROR: PyInstaller build failed. 1>&2
    exit /b 1
)

if not exist "build\dist\hello.exe" (
    echo ERROR: Expected executable build\dist\hello.exe was not created. 1>&2
    exit /b 1
)

"build\dist\hello.exe" > "build\smoke-test.txt" 2>&1
if errorlevel 1 (
    echo ERROR: Executable smoke test failed. 1>&2
    exit /b 1
)

echo CI PASSED
exit /b 0
