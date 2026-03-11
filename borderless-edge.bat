@echo off
REM Wrapper script that calls PowerShell version to handle special characters properly
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0borderless-edge.ps1" %*
