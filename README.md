<div align="center">

# ⚡ Antigravity Portable

### Run Antigravity & Its Complete Memory Anywhere — Zero Reinstallation, Zero Setup

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows&logoColor=white)](#)
[![Portability](https://img.shields.io/badge/Portability-100%25%20Plug%20%26%20Play-10B981?style=for-the-badge)](#)
[![Memory Persistence](https://img.shields.io/badge/State-Continuous%20Brain-8B5CF6?style=for-the-badge)](#)
[![License](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](#)

<p align="center">
  <b>Antigravity</b>, aapki <b>Chat History / Memory</b>, <b>Login Sessions</b>, <b>Tools (Git/Node.js)</b> aur <b>Workspaces</b> ko kisi bhi external SSD/USB drive se seamlessly chalane ki automated architecture.
</p>

[Quick Start](#-quick-start-30-seconds) • [Architecture](#-architecture) • [Features](#-key-features) • [Scripts](#-scripts-repository) • [Troubleshooting](#-troubleshooting)

---

</div>

## 🌟 Key Features

<table>
  <tr>
    <td width="50%">
      <h3>🧠 Continuous Brain & Memory</h3>
      Saari chat transcripts, thinking logs, custom skills aur task artifacts external drive se load hote hain. Jahan kaam roka tha, theek wahin se dubara shuru hoga.
    </td>
    <td width="50%">
      <h3>⚡ 1-Click Auto Wrapper</h3>
      Single double-click par environment tools inject honge, memory mount hogi, app launch hoga aur window close karte hi <b>auto-unmount</b> ho jayega.
    </td>
  </tr>
  <tr>
    <td width="50%">
      <h3>🧰 Portable Toolchain (Zero PC Installs)</h3>
      Host PC par Node.js ya Git install na hone par bhi aapke projects bina kisi error ke run honge. Everything runs isolated from the drive.
    </td>
    <td width="50%">
      <h3>🛡️ Safe Snapshots & Crash Protection</h3>
      Achanak power cut ya drive pull hone se data corruption na ho, iske liye har launch par real-time safety snapshots maintain hote hain.
    </td>
  </tr>
</table>

---

## 📁 Architecture Layout

External drive par organized folder hierarchy:

```text
X:\AntigravityPortable\
├── 📂 app\                    <-- Antigravity application binaries
├── 📂 data\
│   ├── 📂 .gemini\            <-- Memory, Brain, Transcripts, Skills & Configs
│   ├── 📂 appdata\            <-- Electron Login & Session Tokens (%APPDATA%\Antigravity)
│   └── 📂 backups\            <-- Automated brain snapshots (Crash protection)
├── 📂 tools\                  <-- Portable Toolchain (Isolated from host PC)
│   ├── 📂 git\                <-- MinGit / Portable Git for Windows
│   │   ├── 📂 cmd\ (git.exe)
│   │   └── .gitconfig         <-- Persistent Git Identity & LongPaths enabled
│   ├── 📂 node\               <-- Standalone Node.js .zip (node.exe, npm)
│   ├── 📂 node_cache\         <-- NPM Cache on drive (Host C: drive remains 100% clean)
│   └── 📂 vscode\             <-- (Optional) VS Code Portable Edition
├── 📂 projects\               <-- Coding repositories & workspaces
├── 📜 Antigravity_Auto.bat    <-- Recommended: All-in-One Auto Wrapper
├── 📜 setup_portable_drive.bat<-- 1-Click Automated Drive Setup Script
├── 📜 start_antigravity.bat   <-- Standalone Launcher
└── 📜 eject_antigravity.bat   <-- Safe Unmount Script
```

---

## 🚀 Quick Start (30 Seconds)

### Option A: Automated Cloner (Recommended)

Aapko manually kuch copy-paste karne ki zaroorat nahi hai:

1. Apni external drive plug-in karein (e.g. `E:`, `D:`, ya `X:`).
2. Is repository se **[`setup_portable_drive.bat`](#setup_portable_drivebat)** run karein.
3. Drive letter enter karein — script automatically pura folder layout create karke saari Memory, App binaries aur Scripts multi-threaded speed se copy kar degi!

---

### Option B: Manual Setup

<details>
<summary><b>Click to expand Manual Setup Instructions</b></summary>
<br>

1. **Drive Format:** External drive ka file system **NTFS** hona chahiye (FAT32/exFAT symlinks properly support nahi karte).
2. **Drive Letter:** Windows me `Win + X` &rarr; *Disk Management* me jakar drive ko persistent letter assign karein (jaise `X:`).
3. **Data Transfer:**
   - Copy `C:\Users\<username>\.gemini` &rarr; `X:\AntigravityPortable\data\.gemini`
   - Copy `C:\Users\<username>\AppData\Roaming\Antigravity` &rarr; `X:\AntigravityPortable\data\appdata`
   - Copy `C:\Users\<username>\AppData\Local\Programs\Antigravity` &rarr; `X:\AntigravityPortable\app`
4. **Fast Robocopy Commands:**
   ```cmd
   robocopy "C:\Users\%USERNAME%\.gemini" "X:\AntigravityPortable\data\.gemini" /E /MT:8
   robocopy "C:\Users\%USERNAME%\AppData\Roaming\Antigravity" "X:\AntigravityPortable\data\appdata" /E /MT:8
   robocopy "C:\Users\%USERNAME%\AppData\Local\Programs\Antigravity" "X:\AntigravityPortable\app" /E /MT:8
   ```

</details>

---

## 📜 Scripts Repository

### 1. `Antigravity_Auto.bat` (All-in-One Auto Wrapper)

> [!TIP]
> **Recommended Workflow:** Naye PC par sirf is script par double-click karein. Yeh self-elevate hokar memory mount karegi aur app close hone par **khud-ba-khud auto-unmount** kar degi!

<details open>
<summary><b>View Script: Antigravity_Auto.bat</b></summary>

```cmd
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

:: 4. Clean Stale Lock Files (Crash safety)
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

:: 9. Robust Process Monitor Loop (Electron Multi-Process Proof)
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
```

</details>

---

### 2. `setup_portable_drive.bat` (1-Click Automated Cloner)

<details>
<summary><b>View Script: setup_portable_drive.bat</b></summary>

```cmd
@echo off
setlocal enabledelayedexpansion
title Setup Antigravity Portable Drive

echo =======================================================
echo     ANTIGRAVITY PORTABLE DRIVE SETUP & DATA CLONER
echo =======================================================
echo.

set /p TARGET_DRIVE="Enter your external drive letter (e.g. E: or D: or X:): "
if not defined TARGET_DRIVE (
    echo [ERROR] No drive letter entered. Exiting.
    pause
    exit /b
)

set "DRV=%TARGET_DRIVE:~0,1%:"
if not exist "%DRV%\" (
    echo [ERROR] Drive %DRV% is not accessible or not connected.
    pause
    exit /b
)

set "DEST=%DRV%\AntigravityPortable"
echo Target Destination: %DEST%
echo.

:: 1. Create Directory Layout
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

:: 2. Copy Memory & Brain (.gemini)
echo [2/5] Copying Memory, Brain & Skills (.gemini)...
robocopy "%USERPROFILE%\.gemini" "%DEST%\data\.gemini" /E /MT:8 /XD "scratch" /NFL /NDL /NJH /NJS

:: 3. Copy Session & Auth State (AppData\Roaming\Antigravity)
echo [3/5] Copying Login State & Auth Tokens (AppData)...
if exist "%APPDATA%\Antigravity" (
    robocopy "%APPDATA%\Antigravity" "%DEST%\data\appdata" /E /MT:8 /NFL /NDL /NJH /NJS
)

:: 4. Copy Antigravity Application Binaries
echo [4/5] Copying Antigravity Application Binaries...
set "SRC_APP=%LOCALAPPDATA%\Programs\Antigravity"
if exist "%SRC_APP%" (
    robocopy "%SRC_APP%" "%DEST%\app" /E /MT:8 /NFL /NDL /NJH /NJS
) else (
    echo [WARN] Antigravity binaries not found at default location. Please copy them manually into %DEST%\app.
)

:: 5. Copy Scripts & Configurations into Root of Destination
echo [5/5] Deploying Launcher Scripts & Configs...
copy /Y "%~dp0Antigravity_Auto.bat" "%DEST%\Antigravity_Auto.bat" >nul
copy /Y "%~dp0start_antigravity.bat" "%DEST%\start_antigravity.bat" >nul
copy /Y "%~dp0eject_antigravity.bat" "%DEST%\eject_antigravity.bat" >nul
copy /Y "%~dp0.gitconfig" "%DEST%\tools\git\.gitconfig" >nul
copy /Y "%~dp0antigravity_portable_guide.md" "%DEST%\antigravity_portable_guide.md" >nul
copy /Y "%~dp0antigravity_portable_guide.html" "%DEST%\antigravity_portable_guide.html" >nul

echo.
echo [SUCCESS] Setup complete! On any PC, simply double-click Antigravity_Auto.bat.
pause
```

</details>

---

## 🔄 Updates & Lifecycle

| Component | Storage Location | Behavior on Updates |
| :--- | :--- | :--- |
| **Memory, Brain & History** | `data\.gemini\antigravity\brain\` | **100% Automatic:** Real-time auto-saved. Software updates never touch or delete this. |
| **Login & Window State** | `data\appdata\` | **100% Automatic:** Persistent login session across any Windows machine. |
| **Skills & Custom Rules** | `data\.gemini\skills\` | **100% Automatic:** Custom rules & tools stay permanent on your drive. |
| **Core Antigravity App** | `app\` | When a new version is released on your main PC, copy-paste the new folder into `app\`. |
| **Portable Toolchain (Node/Git)** | `tools\` | Download new standalone binaries whenever you need a version bump. |

---

## 🛠️ Troubleshooting

> [!IMPORTANT]
> **Access Denied / Link Error?**  
> Hamari updated script `Antigravity_Auto.bat` me **Self-Elevation** built-in hai. Agar normal user prompt ho, toh bas UAC prompt me **Yes** par click karein.

> [!WARNING]
> **Drive Letter Conflicts?**  
> Scripts `%~dp0` dynamic detection use karti hain, isliye kisi bhi letter par script chal jayegi. Lekin stable workspace paths ke liye Windows `diskmgmt.msc` se drive letter ko **`X:`** fix rakhna best practice hai.

---

<div align="center">

Made with ❤️ for Antigravity Developers • Fully Portable Architecture

</div>
