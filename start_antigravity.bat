@echo off
setlocal enabledelayedexpansion
title Antigravity Portable Master Launcher v2

:: 1. Auto Self-Elevation (Asks for Administrator if not elevated)
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [INFO] Requesting Administrator privileges for directory junction...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process cmd -ArgumentList '/c \"\"%~f0\"\"' -Verb RunAs"
    exit /b
)

:: 2. Auto-detect directories
set "ROOT_DIR=%~dp0"
set "DATA_DIR=%ROOT_DIR%data\.gemini"
set "APPDATA_SRC=%ROOT_DIR%data\appdata"
set "BACKUP_DIR=%ROOT_DIR%data\backups"
set "TARGET_LINK=%USERPROFILE%\.gemini"
set "TARGET_APPDATA=%APPDATA%\Antigravity"

echo =======================================================
echo        ANTIGRAVITY PORTABLE MASTER LAUNCHER (v2)
echo =======================================================
echo Root Drive : %ROOT_DIR%
echo Data Path  : %DATA_DIR%
echo.

:: 3. Inject Toolchain
if exist "%ROOT_DIR%tools\git\cmd" (
    set "PATH=%ROOT_DIR%tools\git\cmd;%PATH%"
    echo [OK] Portable Git injected.
)
if exist "%ROOT_DIR%tools\node" (
    set "PATH=%ROOT_DIR%tools\node;%PATH%"
    echo [OK] Portable Node.js injected.
)
if not exist "%ROOT_DIR%tools\node_cache" mkdir "%ROOT_DIR%tools\node_cache"
set "npm_config_cache=%ROOT_DIR%tools\node_cache"

if exist "%ROOT_DIR%tools\git\.gitconfig" (
    set "GIT_CONFIG_GLOBAL=%ROOT_DIR%tools\git\.gitconfig"
    echo [OK] Git User Identity linked.
)

:: 4. Clean Stale Lock Files
if exist "%DATA_DIR%\antigravity\antigravity_state.pbtxt.lock" del /f /q "%DATA_DIR%\antigravity\antigravity_state.pbtxt.lock" 2>nul

:: 5. Quick Safety Backup
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
if exist "%DATA_DIR%\antigravity\brain" (
    echo [BACKUP] Syncing latest brain state snapshot...
    robocopy "%DATA_DIR%\antigravity\brain" "%BACKUP_DIR%\brain_snapshot" /MIR /NFL /NDL /NJH /NJS /nc /ns /np >nul
)

:: 6. Mount Memory (.gemini)
if exist "%TARGET_LINK%" (
    rmdir "%TARGET_LINK%" 2>nul
    if exist "%TARGET_LINK%" (
        echo [INFO] Backing up host PC original .gemini folder...
        move "%TARGET_LINK%" "%USERPROFILE%\.gemini.host_backup" >nul
    )
)
echo [INFO] Linking memory (.gemini) to host profile...
mklink /J "%TARGET_LINK%" "%DATA_DIR%" >nul

:: 7. Mount Login State (%APPDATA%\Antigravity)
if not exist "%APPDATA_SRC%" mkdir "%APPDATA_SRC%"
if exist "%TARGET_APPDATA%" (
    rmdir "%TARGET_APPDATA%" 2>nul
    if exist "%TARGET_APPDATA%" (
        move "%TARGET_APPDATA%" "%APPDATA%\Antigravity.host_backup" >nul
    )
)
echo [INFO] Linking login session to host profile...
mklink /J "%TARGET_APPDATA%" "%APPDATA_SRC%" >nul

echo [SUCCESS] Complete Memory & Login State Mounted!
echo.

:: 8. Locate and Launch Antigravity
set "APP_EXE="
if exist "%ROOT_DIR%app\Antigravity.exe" set "APP_EXE=%ROOT_DIR%app\Antigravity.exe"
if not defined APP_EXE if exist "%ROOT_DIR%app\antigravity.exe" set "APP_EXE=%ROOT_DIR%app\antigravity.exe"
if not defined APP_EXE if exist "%LOCALAPPDATA%\Programs\Antigravity\Antigravity.exe" set "APP_EXE=%LOCALAPPDATA%\Programs\Antigravity\Antigravity.exe"

if defined APP_EXE (
    echo Launching: !APP_EXE!
    start "" "!APP_EXE!"
) else (
    echo Launching system antigravity...
    start "" antigravity
)

echo Done. You can close this window.
timeout /t 3 >nul
exit
