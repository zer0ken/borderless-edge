@echo off
setlocal enabledelayedexpansion

REM Check for admin privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Error: This script requires administrator privileges.
    echo Please right-click and select "Run as administrator"
    pause
    exit /b 1
)

REM Get current directory
set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

REM Get current system PATH
for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path 2^>nul') do set "CURRENT_PATH=%%b"
if not defined CURRENT_PATH (
    echo Error: Unable to read system PATH from registry.
    pause
    exit /b 1
)

REM Check if directory is in PATH
echo %CURRENT_PATH% | find /i "%SCRIPT_DIR%" >nul
if %errorLevel% neq 0 (
    echo Directory not found in PATH: %SCRIPT_DIR%
    pause
    exit /b 0
)

REM Remove from PATH (handle leading, trailing, and middle occurrences)
REM NOTE: Batch string substitution is case-sensitive, while the find command above is case-insensitive.
REM If the PATH contains mixed-case directory names, the find check may succeed but removal may fail.
set "NEW_PATH=!CURRENT_PATH:%SCRIPT_DIR%;=!"
set "NEW_PATH=!NEW_PATH:;%SCRIPT_DIR%=!"
set "NEW_PATH=!NEW_PATH:%SCRIPT_DIR%=!"
REM Remove any orphaned leading/trailing semicolons
if "!NEW_PATH:~0,1!"==";" set "NEW_PATH=!NEW_PATH:~1!"
if "!NEW_PATH:~-1!"==";" set "NEW_PATH=!NEW_PATH:~0,-1!"

REM Write back to registry
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path /t REG_EXPAND_SZ /d "%NEW_PATH%" /f >nul
if %errorLevel% neq 0 (
    echo Error: Failed to update system PATH in registry.
    pause
    exit /b 1
)

echo Successfully removed from PATH: %SCRIPT_DIR%
echo.
echo Please restart your command prompt for changes to take effect.
pause
