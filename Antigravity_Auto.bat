@echo off
setlocal enabledelayedexpansion
title Antigravity Automatic Portable Session

:: 1. Auto Self-Elevation (Asks for Administrator if not elevated)
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [INFO] Requesting Administrator privileges for directory junction...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process cmd -ArgumentList '/c \"\"%~f0\"\"' -Verb RunAs"
    exit /b
)

:: 2. Detect directories
set "ROOT_DIR=%~dp0"
set "DATA_DIR=%ROOT_DIR%data\.gemini"
set "APPDATA_SRC=%ROOT_DIR%data\appdata"
set "BACKUP_DIR=%ROOT_DIR%data\backups"
set "TARGET_LINK=%USERPROFILE%\.gemini"
set "TARGET_APPDATA=%APPDATA%\Antigravity"

echo =======================================================
echo     ANTIGRAVITY AUTOMATIC SESSION (AUTO MOUNT/UNMOUNT)
echo =======================================================
echo Root Path : %ROOT_DIR%
echo.

:: 3. Inject Toolchain (Git, Node) into PATH
if exist "%ROOT_DIR%tools\git\cmd" (
    set "PATH=%ROOT_DIR%tools\git\cmd;%PATH%"
    echo [OK] Portable Git linked.
)
if exist "%ROOT_DIR%tools\node" (
    set "PATH=%ROOT_DIR%tools\node;%PATH%"
    echo [OK] Portable Node.js linked.
)
if not exist "%ROOT_DIR%tools\node_cache" mkdir "%ROOT_DIR%tools\node_cache"
set "npm_config_cache=%ROOT_DIR%tools\node_cache"
if exist "%ROOT_DIR%tools\git\.gitconfig" (
    set "GIT_CONFIG_GLOBAL=%ROOT_DIR%tools\git\.gitconfig"
    echo [OK] Portable Git config linked.
)

:: 4. Clean Stale Lock Files (Prevents workspace lock issues on crash)
if exist "%DATA_DIR%\antigravity\antigravity_state.pbtxt.lock" del /f /q "%DATA_DIR%\antigravity\antigravity_state.pbtxt.lock" 2>nul

:: 5. Quick Safety Snapshot of Brain / Transcripts
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
if exist "%DATA_DIR%\antigravity\brain" (
    echo [1/3] Syncing latest brain state snapshot...
    robocopy "%DATA_DIR%\antigravity\brain" "%BACKUP_DIR%\brain_snapshot" /MIR /NFL /NDL /NJH /NJS /nc /ns /np >nul
)

:: 6. Mount Memory (.gemini)
if exist "%TARGET_LINK%" (
    rmdir "%TARGET_LINK%" 2>nul
    if exist "%TARGET_LINK%" move "%TARGET_LINK%" "%USERPROFILE%\.gemini.host_backup" >nul
)
mklink /J "%TARGET_LINK%" "%DATA_DIR%" >nul

:: 7. Mount Login Session (AppData)
if not exist "%APPDATA_SRC%" mkdir "%APPDATA_SRC%"
if exist "%TARGET_APPDATA%" (
    rmdir "%TARGET_APPDATA%" 2>nul
    if exist "%TARGET_APPDATA%" move "%TARGET_APPDATA%" "%APPDATA%\Antigravity.host_backup" >nul
)
mklink /J "%TARGET_APPDATA%" "%APPDATA_SRC%" >nul

echo [2/3] Memory & Session mounted successfully.
echo [3/3] Launching Antigravity and monitoring process...
echo.
echo =======================================================
echo   DO NOT CLOSE THIS CONSOLE WINDOW MANUALLY.
echo   When you close Antigravity, this will auto-unmount!
echo =======================================================

:: 8. Locate and Launch Antigravity
set "APP_EXE="
if exist "%ROOT_DIR%app\Antigravity.exe" set "APP_EXE=%ROOT_DIR%app\Antigravity.exe"
if not defined APP_EXE if exist "%ROOT_DIR%app\antigravity.exe" set "APP_EXE=%ROOT_DIR%app\antigravity.exe"
if not defined APP_EXE if exist "%LOCALAPPDATA%\Programs\Antigravity\Antigravity.exe" set "APP_EXE=%LOCALAPPDATA%\Programs\Antigravity\Antigravity.exe"

if defined APP_EXE (
    start "" "!APP_EXE!"
) else (
    start "" antigravity
)

:: 9. Robust Process Monitor Loop (Electron Child-Process Proof)
timeout /t 5 >nul
:WAIT_LOOP
tasklist /FI "IMAGENAME eq Antigravity.exe" 2>nul | find /I "Antigravity.exe" >nul
if %errorLevel% equ 0 (
    timeout /t 3 >nul
    goto WAIT_LOOP
)

:: 10. AUTO-CLEANUP & UNMOUNT (Runs immediately when Antigravity closes)
echo.
echo [AUTO-CLEANUP] Antigravity closed. Detaching memory and sessions...

if exist "%TARGET_LINK%" rmdir "%TARGET_LINK%" 2>nul
if exist "%USERPROFILE%\.gemini.host_backup" move "%USERPROFILE%\.gemini.host_backup" "%USERPROFILE%\.gemini" >nul

if exist "%TARGET_APPDATA%" rmdir "%TARGET_APPDATA%" 2>nul
if exist "%APPDATA%\Antigravity.host_backup" move "%APPDATA%\Antigravity.host_backup" "%APPDATA%\Antigravity" >nul

echo [DONE] Memory safely unmounted. Safe to unplug drive!
timeout /t 2 >nul
exit
