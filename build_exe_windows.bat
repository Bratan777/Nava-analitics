@echo off
setlocal enabledelayedexpansion
title Build KG-VA-Analytics.exe
cd /d "%~dp0"

set "PY_CMD="
py -3 -c "import sys" >nul 2>nul && set "PY_CMD=py -3"
if not defined PY_CMD (python -c "import sys" >nul 2>nul && set "PY_CMD=python")
if not defined PY_CMD (
    echo [ERROR] Python 3.10+ not found. Install from https://www.python.org/downloads/
    pause
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" !PY_CMD! -m venv .venv
".venv\Scripts\python.exe" -m pip install -r requirements.txt pyinstaller
".venv\Scripts\pyinstaller.exe" --noconfirm --clean --onefile --name "KG-VA-Analytics" ^
  --add-data "frontend;frontend" ^
  --add-data "data\kg_va_analytics.db;data" ^
  --hidden-import "uvicorn.logging" ^
  --hidden-import "uvicorn.loops" ^
  --hidden-import "uvicorn.loops.auto" ^
  --hidden-import "uvicorn.protocols" ^
  --hidden-import "uvicorn.protocols.http" ^
  --hidden-import "uvicorn.protocols.http.auto" ^
  --hidden-import "uvicorn.protocols.websockets" ^
  --hidden-import "uvicorn.protocols.websockets.auto" ^
  --hidden-import "uvicorn.lifespan" ^
  --hidden-import "uvicorn.lifespan.on" ^
  launcher_exe.py

echo.
echo Done! Check dist\KG-VA-Analytics.exe
pause
