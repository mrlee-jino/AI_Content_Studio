@echo off
title AI Content Studio Setup

echo ==========================================
echo        AI CONTENT STUDIO SETUP
echo ==========================================
echo.

where powershell >nul 2>nul
if errorlevel 1 (
    echo ERROR: PowerShell was not found.
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup.ps1"
if errorlevel 1 (
    echo.
    echo Setup did not complete. Read the error above.
    pause
    exit /b 1
)

echo.
pause
