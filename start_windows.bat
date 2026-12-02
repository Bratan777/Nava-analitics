@echo off
setlocal enabledelayedexpansion
title KG VA Analytics
cd /d "%~dp0"

echo ============================================================
echo   KG VA Analytics - Starting...
echo ============================================================
echo.

set "PY_CMD="

py -3 -c "import sys; assert sys.version_info >= (3, 10)" >nul 2>nul
if !errorlevel! equ 0 (
    set "PY_CMD=py -3"
)

if not defined PY_CMD (
    python -c "import sys; assert sys.version_info >= (3, 10)" >nul 2>nul
    if !errorlevel! equ 0 (
        set "PY_CMD=python"
    )
)

if not defined PY_CMD (
    python3 -c "import sys; assert sys.version_info >= (3, 10)" >nul 2>nul
    if !errorlevel! equ 0 (
        set "PY_CMD=python3"
    )
)

if not defined PY_CMD (
    for /d %%D in ("%LOCALAPPDATA%\Programs\Python\Python3*") do (
        if exist "%%D\python.exe" (
            "%%D\python.exe" -c "import sys; assert sys.version_info >= (3, 10)" >nul 2>nul
            if !errorlevel! equ 0 set "PY_CMD=%%D\python.exe"
        )
    )
)

if not defined PY_CMD (
    echo [ERROR] Python 3.10+ was NOT found on this PC!
    echo.
    echo Please install Python from: https://www.python.org/downloads/
    echo IMPORTANT: Check the box "Add Python to PATH" during installation!
    echo.
    pause
    exit /b 1
)

echo Found Python: !PY_CMD!

if not exist ".venv\Scripts\python.exe" (
    echo.
    echo [1/3] Creating virtual environment...
    !PY_CMD! -m venv .venv
    if !errorlevel! neq 0 (
        echo [ERROR] Failed to create .venv!
        pause
        exit /b 1
    )
)

echo.
echo [2/3] Installing required packages (first launch takes ~30 sec)...
".venv\Scripts\python.exe" -m pip install --disable-pip-version-check -r requirements.txt
if !errorlevel! neq 0 (
    echo.
    echo [ERROR] Package installation failed. Check your internet connection.
    pause
    exit /b 1
)

echo.
echo [3/3] Starting KG VA Analytics server...
echo Browser will open automatically at http://localhost:8080
echo Keep this window open while using the app.
echo ============================================================
echo.

".venv\Scripts\python.exe" launcher_exe.py
if !errorlevel! neq 0 (
    echo.
    echo [ERROR] Server stopped with an error. See message above.
)
pause
