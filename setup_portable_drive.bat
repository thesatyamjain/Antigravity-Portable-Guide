@echo off
setlocal enabledelayedexpansion
title Setup Antigravity Portable Drive

echo =======================================================
echo     ANTIGRAVITY PORTABLE DRIVE SETUP & DATA CLONER
echo =======================================================
echo.

:: 1. Ask for Target Drive
set /p TARGET_DRIVE="Enter your external drive letter (e.g. E: or D: or X:): "
if not defined TARGET_DRIVE (
    echo [ERROR] No drive letter entered. Exiting.
    pause
    exit /b
)

:: Ensure format is like E:
set "DRV=%TARGET_DRIVE:~0,1%:"
if not exist "%DRV%\" (
    echo [ERROR] Drive %DRV% is not accessible or not connected.
    pause
    exit /b
)

set "DEST=%DRV%\AntigravityPortable"
echo.
echo Target Destination: %DEST%
echo.

:: 2. Create Directory Layout
echo [1/5] Creating folder structure on %DRV%...
mkdir "%DEST%\app" 2>nul
mkdir "%DEST%\data\.gemini" 2>nul
mkdir "%DEST%\data\appdata" 2>nul
mkdir "%DEST%\data\backups" 2>nul
mkdir "%DEST%\tools\git\cmd" 2>nul
mkdir "%DEST%\tools\node" 2>nul
mkdir "%DEST%\tools\node_cache" 2>nul
mkdir "%DEST%\tools\vscode" 2>nul
mkdir "%DEST%\projects" 2>nul

:: 3. Copy Memory & Brain (.gemini)
echo [2/5] Copying Memory, Brain & Skills (.gemini)...
robocopy "%USERPROFILE%\.gemini" "%DEST%\data\.gemini" /E /MT:8 /XD "scratch" /NFL /NDL /NJH /NJS

:: 4. Copy Session & Auth State (AppData\Roaming\Antigravity)
echo [3/5] Copying Login State & Auth Tokens (AppData)...
if exist "%APPDATA%\Antigravity" (
    robocopy "%APPDATA%\Antigravity" "%DEST%\data\appdata" /E /MT:8 /NFL /NDL /NJH /NJS
)

:: 5. Copy Antigravity Application Binaries
echo [4/5] Copying Antigravity Application Binaries...
set "SRC_APP=%LOCALAPPDATA%\Programs\Antigravity"
if exist "%SRC_APP%" (
    robocopy "%SRC_APP%" "%DEST%\app" /E /MT:8 /NFL /NDL /NJH /NJS
) else (
    echo [WARN] Antigravity binaries not found at default location. Please copy them manually into %DEST%\app.
)

:: 6. Copy Scripts & Configurations into Root of Destination
echo [5/5] Deploying Launcher Scripts & Configs...
copy /Y "%~dp0Antigravity_Auto.bat" "%DEST%\Antigravity_Auto.bat" >nul
copy /Y "%~dp0start_antigravity.bat" "%DEST%\start_antigravity.bat" >nul
copy /Y "%~dp0eject_antigravity.bat" "%DEST%\eject_antigravity.bat" >nul
copy /Y "%~dp0.gitconfig" "%DEST%\tools\git\.gitconfig" >nul
copy /Y "%~dp0antigravity_portable_guide.md" "%DEST%\antigravity_portable_guide.md" >nul
copy /Y "%~dp0antigravity_portable_guide.html" "%DEST%\antigravity_portable_guide.html" >nul

echo.
echo =======================================================
echo   [SUCCESS] ANTIGRAVITY PORTABLE SETUP COMPLETE!
echo =======================================================
echo.
echo Your portable environment is ready at:
echo   %DEST%
echo.
echo On any PC, simply plug in this drive and double-click:
echo   %DEST%\Antigravity_Auto.bat
echo.
pause
