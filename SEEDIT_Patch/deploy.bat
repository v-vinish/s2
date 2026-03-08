@echo off
title SEED-IT Patch Installer
color 0A

:: Check for admin rights
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo ============================================
    echo  ERROR: Please run as Administrator!
    echo  Right-click this file and select
    echo  "Run as administrator"
    echo ============================================
    pause
    exit /b 1
)

set "TARGET=C:\Program Files (x86)\SEED-IT Assessment Platform"

:: Check if SEED-IT is installed
if not exist "%TARGET%" (
    echo ============================================
    echo  ERROR: SEED-IT not found at:
    echo  %TARGET%
    echo ============================================
    pause
    exit /b 1
)

:: Check that patch files exist next to this bat
if not exist "%~dp0SEED-IT.exe" (
    echo ERROR: SEED-IT.exe not found next to this script!
    pause
    exit /b 1
)
if not exist "%~dp0keyboard\__init__.py" (
    echo ERROR: keyboard folder not found next to this script!
    pause
    exit /b 1
)

echo ============================================
echo  SEED-IT Restriction Remover
echo ============================================
echo.
echo Target: %TARGET%
echo.

:: Kill SEED-IT if running
taskkill /f /im SEED-IT.exe >nul 2>&1

:: Backup original exe if no backup exists yet
if not exist "%TARGET%\SEED-IT.exe.backup" (
    echo [1/3] Creating backup of original exe...
    copy /Y "%TARGET%\SEED-IT.exe" "%TARGET%\SEED-IT.exe.backup" >nul
    echo       Backup saved as SEED-IT.exe.backup
) else (
    echo [1/3] Backup already exists, skipping.
)

:: Copy patched exe
echo [2/3] Replacing SEED-IT.exe...
copy /Y "%~dp0SEED-IT.exe" "%TARGET%\SEED-IT.exe" >nul
if %errorlevel% neq 0 (
    echo       FAILED to copy exe!
    pause
    exit /b 1
)
echo       Done.

:: Copy keyboard stubs
echo [3/3] Installing keyboard module stubs...
if not exist "%TARGET%\_internal\keyboard" mkdir "%TARGET%\_internal\keyboard"
xcopy /Y /Q "%~dp0keyboard\*" "%TARGET%\_internal\keyboard\" >nul
if %errorlevel% neq 0 (
    echo       FAILED to copy keyboard stubs!
    pause
    exit /b 1
)
echo       Done.

echo.
echo ============================================
echo  SUCCESS! Copy/paste restrictions removed.
echo  A backup was saved as SEED-IT.exe.backup
echo ============================================
echo.
pause
