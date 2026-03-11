@echo off
setlocal

REM Check for 32-bit Edge path first
if exist "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" (
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --app="%~1"
    exit /b
)

REM Fall back to 64-bit Edge path
if exist "C:\Program Files\Microsoft\Edge\Application\msedge.exe" (
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe" --app="%~1"
    exit /b
)

REM Edge not found
echo Error: Microsoft Edge not found in standard installation paths.
echo Please ensure Edge is installed or edit borderless-edge.bat with your Edge path.
exit /b 1
