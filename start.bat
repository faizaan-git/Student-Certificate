@echo off
cd /d "%~dp0"

echo Starting Student Attendance...

if not exist "node_modules\" (
    echo Installing dependencies...
    call npm install
    if errorlevel 1 (
        echo.
        echo Dependency installation failed.
        pause
        exit /b 1
    )
)

npm start

if errorlevel 1 (
    echo.
    echo The program stopped unexpectedly.
    pause
)
