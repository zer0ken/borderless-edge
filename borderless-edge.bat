@echo off
setlocal enabledelayedexpansion

REM Get URL argument
set "URL=%~1"

REM Add https:// if no protocol specified
if not "%URL%"=="" (
    echo %URL% | findstr /B /I "http:// https:// file:///" >nul
    if !errorLevel! neq 0 (
        set "URL=https://%URL%"
    )
)

REM Check for 32-bit Edge path first
if exist "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" (
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --app="!URL!"
    exit /b
)

REM Fall back to 64-bit Edge path
if exist "C:\Program Files\Microsoft\Edge\Application\msedge.exe" (
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe" --app="!URL!"
    exit /b
)

REM Edge not found
echo Error: Microsoft Edge not found in standard installation paths.
echo Please ensure Edge is installed or edit borderless-edge.bat with your Edge path.
exit /b 1
