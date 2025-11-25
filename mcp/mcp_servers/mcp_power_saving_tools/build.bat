@echo off
REM Build script for Power Saving Tools Server

echo Building Power Saving MCP Tools...

REM Check if Python is available
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python is not installed or not found in PATH.
    exit /b 1
)

REM Create virtual environment if it doesn't exist
if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
)

REM Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate.bat

REM Install/upgrade dependencies
echo Installing dependencies...
python -m pip install --upgrade pip
pip install -r requirements.txt

REM Build the executable
echo Building executable...
python -m PyInstaller power_saving_server.spec

if %errorlevel% equ 0 (
    echo Build successful!
    echo Executable created at: dist\power-saving-mcp-server.exe
    
    REM Basic test
    echo Testing executable...
    dist\power-saving-mcp-server.exe version --json
    
    if %errorlevel% equ 0 (
        echo Executable test passed!
    ) else (
        echo Warning: Executable test failed
    )
) else (
    echo Build failed!
    exit /b 1
)

echo Build process completed.
pause
