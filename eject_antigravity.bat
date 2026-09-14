@echo off
setlocal enabledelayedexpansion
title Unmount Antigravity Portable v2

:: 1. Auto Self-Elevation (Asks for Administrator if not elevated)
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [INFO] Requesting Administrator privileges to unmount junctions...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process cmd -ArgumentList '/c \"\"%~f0\"\"' -Verb RunAs"
    exit /b
)

set "TARGET_LINK=%USERPROFILE%\.gemini"
set "TARGET_APPDATA=%APPDATA%\Antigravity"

echo =======================================================
echo        UNMOUNTING ANTIGRAVITY PORTABLE (v2)
echo =======================================================
echo.

:: 1. Detach Memory (.gemini)
if exist "%TARGET_LINK%" (
    echo Removing .gemini junction from host...
    rmdir "%TARGET_LINK%"
)
if exist "%USERPROFILE%\.gemini.host_backup" (
    echo Restoring host's original .gemini folder...
    move "%USERPROFILE%\.gemini.host_backup" "%USERPROFILE%\.gemini" >nul
)

:: 2. Detach Login/Session State (%APPDATA%\Antigravity)
if exist "%TARGET_APPDATA%" (
    echo Removing AppData junction from host...
    rmdir "%TARGET_APPDATA%"
)
if exist "%APPDATA%\Antigravity.host_backup" (
    echo Restoring host's original AppData folder...
    move "%APPDATA%\Antigravity.host_backup" "%APPDATA%\Antigravity" >nul
)

echo.
echo [SUCCESS] Memory and Session cleanly unmounted.
echo You can now safely remove your external drive.
pause
