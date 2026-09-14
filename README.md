<div align="center">

# ⚡ Antigravity Portable Master Guide

### Run Antigravity & Its Complete Memory Anywhere — Zero Reinstallation, Zero Setup

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows&logoColor=white)](#)
[![Portability](https://img.shields.io/badge/Portability-100%25%20Plug%20%26%20Play-10B981?style=for-the-badge)](#)
[![Memory Persistence](https://img.shields.io/badge/State-Continuous%20Brain-8B5CF6?style=for-the-badge)](#)
[![License](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](#)

<p align="center">
  <b>Antigravity</b>, aapki <b>Chat History / Memory</b>, <b>Login Sessions</b>, <b>Tools (Git/Node.js)</b> aur <b>Workspaces</b> ko kisi bhi external SSD/USB drive se seamlessly chalane ki automated architecture.
</p>

[Step 0: NTFS & Drive Setup](#step-0-drive-format-ntfs--letter-assignment) • [Step 1: Layout](#step-1-external-drive-master-layout) • [★ 1-Click Cloner](#-1-click-automated-drive-cloner-setup_portable_drivebat) • [★ Auto Wrapper](#-recommended-all-in-one-auto-wrapper-antigravity_autobat) • [Updates](#step-6-software--memory-updates-lifecycle) • [Secrets](#step-9-wo-4-secret-cheezein-jo-log-bhool-jaate-hain) • [USB Auto-Run](#step-10-usb-drive-plug-in-karte-hi-auto-run-setup)

---

</div>

## 🌟 Summary Highlights

<table>
  <tr>
    <td width="50%">
      <h3>🧠 Continuous Memory</h3>
      Aapki saari chat history, transcripts, thinking logs, task plans aur artifacts direct external drive se chalenge. Jahan kaam roka tha, theek wahin se dubara shuru hoga.
    </td>
    <td width="50%">
      <h3>🚀 No PC Installation</h3>
      Host PC par Antigravity, Node.js ya Git pehle se install hone ki bilkul zaroorat nahi hai. Sab kuch drive se isolated chalega.
    </td>
  </tr>
  <tr>
    <td width="50%">
      <h3>⚡ 1-Click Auto Wrapper</h3>
      Double click karte hi portable tools inject honge, memory mount hogi, app start hoga aur window close karte hi <b>auto-unmount</b> ho jayega.
    </td>
    <td width="50%">
      <h3>🛡️ Crash & Update Proof</h3>
      Power cut ya sudden drive pull se bachne ke liye auto-snapshot backup aur update-safe folder separation architecture.
    </td>
  </tr>
</table>

---

## 📑 Quick Navigation

- [Step 0: Drive Format (NTFS) & Letter Assignment](#step-0-drive-format-ntfs--letter-assignment)
- [Step 1: External Drive Master Layout](#step-1-external-drive-master-layout)
- [★ 1-Click Automated Drive Cloner (setup_portable_drive.bat)](#-1-click-automated-drive-cloner-setup_portable_drivebat)
- [Step 2: Files Copy Process (Manual Alternative)](#step-2-files-copy-process-manual-alternative)
- [Step 3: Portable Tools (Node.js & Git Setup)](#step-3-portable-tools-nodejs--git-setup)
- [★ Recommended: All-in-One Auto Wrapper (Antigravity_Auto.bat)](#-recommended-all-in-one-auto-wrapper-antigravity_autobat)
- [Step 4: Standalone Launcher Script (start_antigravity.bat)](#step-4-standalone-launcher-script-start_antigravitybat)
- [Step 5: Safe Unmount Script (eject_antigravity.bat)](#step-5-safe-unmount-script-eject_antigravitybat)
- [Step 6: Software & Memory Updates Lifecycle](#step-6-software--memory-updates-lifecycle)
- [Step 7: Daily Workflow Checklist](#step-7-daily-workflow-checklist)
- [Step 8: Troubleshooting & Common Problems](#step-8-troubleshooting--common-problems)
- [Step 9: Wo 4 Secret Cheezein Jo Log Bhool Jaate Hain!](#step-9-wo-4-secret-cheezein-jo-log-bhool-jaate-hain)
- [Step 10: USB Drive Plug-in Karte Hi Auto-Run Setup](#step-10-usb-drive-plug-in-karte-hi-auto-run-setup)

---

## Step 0: Drive Format (NTFS) & Letter Assignment

External drive use karne se pehle ye do baatein pakki karein:

### A. File System Check: NTFS Zaroori Hai

> [!CAUTION]
> **Kyun FAT32 ya exFAT nahi chalega?**  
> Windows me Directory Junctions (Symlinks `mklink /J`) **FAT32/exFAT drives par properly support nahi hote**. Sath hi development me lakhon choti files (jaise `node_modules`) hoti hain jo FAT32 par slow aur corrupt ho sakti hain.

- **Check karne ka tarika:** *This PC* me apni drive par Right Click karein &rarr; *Properties* &rarr; **File system: NTFS** hona chahiye.
- Agar exFAT/FAT32 hai, toh apna data backup karke drive ko **NTFS** me format karein.

### B. Fixed Drive Letter (Recommended: X: ya Z:)

Agar Computer A par drive `E:` hai aur Computer B par `F:` ban jaye, toh project relative paths toot sakte hain. Isliye drive ko ek persistent aakhiri letter assign karein:

1. Windows me `Win + X` dabayein aur **Disk Management** kholiye.
2. Apni external drive partition par Right Click karein aur **Change Drive Letter and Paths...** chuniye.
3. Letter ko **`X:`** (ya **`Z:`**) assign kar dein. *(Hamari script dynamically bhi detect karti hai, lekin fixed letter rakhna best practice hai).*

---

## Step 1: External Drive Master Layout

Apni external drive (Maan lijiye `X:`) ke andar ek main folder banayein `X:\AntigravityPortable\` aur uske andar yeh exact structure taiyar karein:

```text
X:\AntigravityPortable\
│
├── 📂 app\                        <-- Antigravity Application (Executables & binaries)
│   ├── Antigravity.exe
│   └── ...
│
├── 📂 data\                       <-- Core Memory, Brain, Artifacts & Settings
│   ├── 📂 .gemini\                <-- Windows %USERPROFILE%\.gemini ka complete clone
│   │   ├── 📂 antigravity\
│   │   │   ├── 📂 brain\          <-- Saari chats, transcripts, logs, step-by-step memory
│   │   │   ├── 📂 mcp\            <-- MCP Server configurations
│   │   │   └── 📂 scratch\        <-- Temporary & scratch files
│   │   └── 📂 skills\             <-- Installed agent skills & configurations
│   ├── 📂 appdata\                <-- Electron Session & Login State (%APPDATA%\Antigravity)
│   └── 📂 backups\                <-- Auto-snapshots (Power cut / crash safety ke liye)
│
├── 📂 tools\                      <-- Portable CLI Tools (Naye PC par install ki jarurat nahi)
│   ├── 📂 git\                    <-- MinGit / Portable Git for Windows
│   │   ├── 📂 cmd\ (git.exe)
│   │   └── .gitconfig          <-- Permanent Git Name & Email Identity
│   ├── 📂 node\                   <-- Standalone Node.js .zip version (node.exe, npm)
│   ├── 📂 node_cache\             <-- NPM cache on drive (C: drive fill hone se bachaye)
│   └── 📂 vscode\                 <-- Optional: VS Code Portable Edition
│
├── 📂 projects\                   <-- Aapke coding projects / repositories
│   ├── website-project\
│   └── app-project\
│
├── 📜 Antigravity_Auto.bat        <-- All-in-One Auto Wrapper (Auto mount, launch & auto eject)
├── 📜 start_antigravity.bat       <-- Standalone 1-Click Launcher (Manual mode)
├── 📜 eject_antigravity.bat       <-- Safe unmount script
└── 📜 setup_portable_drive.bat    <-- 1-Click Automated Cloner & Initial Setup Script
```

---

## ★ 1-Click Automated Drive Cloner (setup_portable_drive.bat)

> [!TIP]
> **Aapko manually ek-ek file copy karne ki zaroorat nahi hai!**  
> Humne ek complete automated setup script taiyar ki hai jo folder structure banati hai, multi-threaded Robocopy se Memory (`.gemini`), AppData session, binaries aur launcher scripts drive me deploy kar deti hai.

<details open>
<summary><b>View Script: setup_portable_drive.bat</b></summary>

```cmd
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
```

</details>

---

## Step 2: Files Copy Process (Manual Alternative)

Agar aap script use na karke manually copy karna chahte hain, toh apne computer se 4 zaroori cheezein external drive me copy karni hain:

### A. Memory & Brain (Sabse Important)

Antigravity ki saari yaadein, transcripts aur skills yahan hoti hain:

| Component | Source (Aapka Current PC) | Destination (External Drive) |
| :--- | :--- | :--- |
| **Memory & Brain** | `C:\Users\<username>\.gemini` | `X:\AntigravityPortable\data\.gemini` |

> [!TIP]
> **Fast Copy Command (PowerShell / CMD):**  
> Agar files bohot zyada hain, toh normal copy-paste अटक sakta hai. Fast copy ke liye Command Prompt me yeh run karein:
> ```cmd
> robocopy "C:\Users\%USERNAME%\.gemini" "X:\AntigravityPortable\data\.gemini" /E /MT:8
> ```

### B. Antigravity Application Binaries

Antigravity ka installed folder copy karein taaki kisi aur PC par install na karna pade:

| Component | Source (Aapka Current PC) | Destination (External Drive) |
| :--- | :--- | :--- |
| **Antigravity App** | `C:\Users\<username>\AppData\Local\Programs\Antigravity` | `X:\AntigravityPortable\app\` |

### C. Login & Session Tokens (AppData)

Naye PC par bar-bar login karne se bachne ke liye session state copy karein:

| Component | Source (Aapka Current PC) | Destination (External Drive) |
| :--- | :--- | :--- |
| **Session & Auth State** | `C:\Users\<username>\AppData\Roaming\Antigravity` | `X:\AntigravityPortable\data\appdata\` |

```cmd
robocopy "C:\Users\%USERNAME%\AppData\Roaming\Antigravity" "X:\AntigravityPortable\data\appdata" /E /MT:8
```

### D. Aapke Coding Projects

Apne saare active project folders ko `X:\AntigravityPortable\projects\` ke andar rakh lijiye.

---

## Step 3: Portable Tools (Node.js & Git Setup)

Jab Antigravity kisi naye PC par chalta hai aur aap usse terminal command chalwate hain (jaise `git status`, `npm run dev`), agar naye PC par Node ya Git nahi hoga toh Antigravity fail ho jayega. Isko solve karne ke liye:

1. **Portable Git Setup:**  
   Official Git website se *"MinGit"* (Windows .zip version) download karein. Use extract karke `X:\AntigravityPortable\tools\git\` me daal dein (Aisa hona chahiye ki `tools\git\cmd\git.exe` maujood ho).
2. **Portable Node.js Setup:**  
   [Nodejs.org](https://nodejs.org) se *Windows Binary (.zip)* version download karein. Extract karke files ko `X:\AntigravityPortable\tools\node\` me daal dein (Aisa hona chahiye ki `tools\node\node.exe` maujood ho).
3. **(Optional) VS Code Portable:**  
   VS Code ki official site se Windows .zip version download karein, extract karein `X:\AntigravityPortable\tools\vscode\` me aur uske andar ek khali folder `data` naam se bana dein (is se VS Code 100% portable ban jata hai).

---

## ★ Recommended: All-in-One Auto Wrapper (Antigravity_Auto.bat)

Ab aapko do alag-alag scripts chalane ki bilkul zaroorat nahi hai. Yeh **Smart Auto-Wrapper** sab kuch automatic kar deta hai:

- **Double Click karte hi:** Auto-elevation check hoga, Portable Tools inject honge, Safety Backup banega, aur Memory + Login Session host profile me mount hokar Antigravity launch ho jayega.
- **Background Process Watchdog:** Script background me silent monitoring karegi jab tak aap Antigravity par kaam kar rahe hain (Electron child-process safe).
- **Auto-Eject on App Close:** Jaise hi aap Antigravity window band (X) karenge, yeh script **khud-ba-khud** host PC se saare links safely detach kar degi aur window close ho jayegi! *Zero extra clicks.*

### Script File: `X:\AntigravityPortable\Antigravity_Auto.bat`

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
```

</details>

---

## Step 4: Standalone Launcher Script (start_antigravity.bat)

Agar aap background watchdog ke bina Antigravity ko launch karna chahte hain aur manual unmount script (Step 5) use karna chahte hain:

### Script File: `X:\AntigravityPortable\start_antigravity.bat`

<details>
<summary><b>View Script: start_antigravity.bat</b></summary>

```cmd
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
```

</details>

---

## Step 5: Safe Unmount Script (eject_antigravity.bat)

Agar aapne Step 4 wali manual script use ki hai, toh kisi doosre ke system par kaam khatam karne ke baad drive direct bahar na kheechein. Pehle Antigravity band karein aur yeh script chalayein:

### Script File: `X:\AntigravityPortable\eject_antigravity.bat`

<details>
<summary><b>View Script: eject_antigravity.bat</b></summary>

```cmd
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
```

</details>

> [!NOTE]
> **Suraksha Guarantee:** Windows me `rmdir` command jab directory junction (`mklink /J`) par chalaya jata hai, toh wo **sirf shortcut link delete karta hai**. Aapki external drive ki ek bhi file delete nahi hoti.

---

## Step 6: Software & Memory Updates Lifecycle

Setup ke baad updates ko lekar bilkul tension-free rahein:

| Component | Kahan Save Hota Hai? | Update Hone Par Kya Hoga? |
| :--- | :--- | :--- |
| **Memory, Brain & History** | `data\.gemini\antigravity\brain\` | **100% Automatic:** Har nayi baat, naya plan, purani history realtime me direct aapki drive me save hoti hai. Kabhi khoti nahi. |
| **Login & Window State** | `data\appdata\` | **100% Automatic:** Bar-bar login karne ki zaroorat nahi padegi. |
| **Skills & Preferences** | `data\.gemini\skills\` & configs | **100% Automatic:** Naye custom rules aur skills drive par hi permanent rehte hain. |
| **Antigravity Core Software** | `app\` folder | Jab naya version aaye: Apne main PC par Antigravity update karke naye program folder ko drive ke `app\` folder me replace (copy-paste) kar dein. |
| **Node / Git Tools** | `tools\` folder | Jab bhi saal-chhe-mahine me naya LTS version chahiye ho, zip download karke replace kar lein. |

---

## Step 7: Daily Workflow Checklist

1. **Naye PC par baithte hi:** External drive plug-in karein &rarr; `Antigravity_Auto.bat` par double-click karein.
2. **Project Kholiye:** Antigravity me apna project hamesha `X:\AntigravityPortable\projects\<your-project>` se kholein.
3. **State Checkpoint:** Kaam chhodne se 1 minute pehle Antigravity se bolein:  
   *"Summarize our current work in task.md and walkthrough.md"*.  
   Is se agle PC par aate hi Antigravity ko exactly pata hoga ki pichle computer par kahan chhoda tha.
4. **Unplug Flow:** Antigravity window band (X) karein. Auto-Wrapper script 2 second me background me sab unmount karke auto-close ho jayegi &rarr; Drive unplug karein.

---

## Step 8: Troubleshooting & Common Problems

### Problem 1: "Access Denied" ya "Cannot create link"
- **Karan:** Host computer par normal user account ko directory junction banane ki permission nahi hai.
- **Nivaran:** Hamari script `Antigravity_Auto.bat` me **Self-Elevation** built-in hai. Bas screen par aane wale UAC Prompt me **Yes** select karein.

### Problem 2: "Node is not recognized" ya "Git is not recognized"
- **Karan:** Host PC par tools nahi hain aur drive ke `tools\` folder me binary ka path galat hai.
- **Nivaran:** Check karein ki `X:\AntigravityPortable\tools\node\node.exe` aur `X:\AntigravityPortable\tools\git\cmd\git.exe` exact usi jagah par hain.

### Problem 3: Drive Letter badal gaya (Computer ne X ki jagah D: ya G: de diya)
- **Nivaran:** Hamari script `%~dp0` use karti hai, isliye script khud nayi drive letter dhoondh legi! Lekin absolute project configs ke liye `diskmgmt.msc` me jaakar drive letter wapas **`X:`** kar lena sabse best hai.

---

## Step 9: Wo 4 Secret Cheezein Jo Log Bhool Jaate Hain!

### 1. Login & Session Tokens (`%APPDATA%\Antigravity`)
Antigravity ek Electron GUI application hai. Uski authentication tokens, user login status aur window settings `%APPDATA%\Antigravity` me hoti hain. Agar aap ise link nahi karenge, toh har naye computer par Antigravity aapko *"Please Login"* bol sakti hai. **Hamari Auto-Wrapper script ise automatically drive ke `data\appdata\` se link kar deti hai**, jisse login session hamesha bana rehta hai!

### 2. NPM Cache Isolation (Host PC C: Drive Protection)
Jab aap terminal me `npm install` chalate hain, toh Node.js default roop se host PC ke C: drive me gigabytes ka cache store karne lagta hai. Agar host PC restricted hai, toh install fail ho jata hai. Launcher script me:
```cmd
set "npm_config_cache=%ROOT_DIR%tools\node_cache"
```
Is se saara package cache aapki external drive ke `tools\node_cache\` me save hota hai. Host PC par 1 byte bhi kooda nahi banta.

### 3. Permanent Git Committer Identity
Naye PC par commit karne par Git error deta hai: *"Please tell me who you are"*. Isse bachne ke liye `X:\AntigravityPortable\tools\git\.gitconfig` file banayein aur usme apna naam likhein:

```ini
[user]
    name = Aapka Naam
    email = aapkaemail@example.com
[core]
    longpaths = true
```

Script automatically `set "GIT_CONFIG_GLOBAL=..."` inject kar deti hai, jisse har computer par aapke naam se hi clean commit hoga!

### 4. Windows Long Paths (> 260 Characters)
Modern web development (React, Next.js) ke `node_modules` me nested folders 260 characters se lambe ho jate hain. Upar di gayi `.gitconfig` me `longpaths = true` enable karne se files bina kisi error ke safely clone aur build hongi.

---

## Step 10: USB Drive Plug-in Karte Hi Auto-Run Setup

Agar aap chahte hain ki aapko double click bhi na karna pade — **jaise hi aap apni USB drive PC me lagayein, Antigravity khud khul jaye**:

### Windows Task Scheduler Method (Best for Your Daily PCs)

Windows me security ke karan default USB autorun band hota hai, lekin apne regular PCs (Office, Home, Laptop) par aap 2 minute me yeh setup kar sakte hain:

1. Windows me **Task Scheduler** search karke kholein.
2. Right side me **Create Task...** par click karein.
3. **General Tab:** Name dein `AutoLaunch_Antigravity` aur check karein *"Run with highest privileges"*.
4. **Triggers Tab:** *New...* &rarr; Begin the task: **On an event** chunein:
   - Log: `Microsoft-Windows-Partition/Diagnostic`
   - Source: `Partition`
   - Event ID: `1006` *(Yeh event tab trigger hota hai jab nayi volume ya USB drive connect hoti hai)*.
5. **Actions Tab:** *New...* &rarr; Action: **Start a program**:
   - Program/script: `cmd.exe`
   - Add arguments: `/c if exist "X:\AntigravityPortable\Antigravity_Auto.bat" "X:\AntigravityPortable\Antigravity_Auto.bat"`
6. **Conditions Tab:** *"Start the task only if the computer is on AC power"* ko **uncheck** kar dein (taaki laptop battery par bhi chale).

> [!TIP]
> **Kamaal Ka Result:**  
> Jaise hi aapki drive connect hogi, Windows Task Scheduler dekhega ki kya `X:\AntigravityPortable\Antigravity_Auto.bat` maujood hai? Agar haan, toh wo bina kisi click ke Antigravity ko Auto-Mount karke screen par launch kar dega!

---

<div align="center">

Made with ❤️ for Antigravity Developers • Fully Portable Master Architecture

</div>
