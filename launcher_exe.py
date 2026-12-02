"""Standalone launcher for PyInstaller Windows executable (KG-VA-Analytics.exe)."""

from __future__ import annotations

import os
import shutil
import socket
import sys
import threading
import time
import webbrowser
from pathlib import Path

import uvicorn

from backend.db import BUNDLE_DIR, DATA_DIR, DB_PATH, ensure_dirs
from backend.main import app


def _seed_initial_db() -> None:
    """Copy bundled initial snapshot DB next to the executable on first launch."""
    ensure_dirs()
    bundled_db = BUNDLE_DIR / "data" / "kg_va_analytics.db"
    if not DB_PATH.exists() and bundled_db.exists() and bundled_db.resolve() != DB_PATH.resolve():
        shutil.copy2(bundled_db, DB_PATH)


def _get_local_ip() -> str:
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.connect(("8.8.8.8", 80))
        ip = s.getsockname()[0]
        s.close()
        return ip
    except Exception:
        return "127.0.0.1"


def _find_free_port(preferred: int) -> int:
    for candidate in [preferred, 8081, 8082, 8085, 8888, 9090]:
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
            try:
                s.bind(("0.0.0.0", candidate))
                return candidate
            except OSError:
                continue
    return preferred


def main() -> None:
    preferred_port = int(os.environ.get("KGVA_PORT", "8080"))
    port = _find_free_port(preferred_port)
    host = os.environ.get("KGVA_HOST", "0.0.0.0")
    _seed_initial_db()

    local_ip = _get_local_ip()
    print("=" * 62)
    print("  KG VA Analytics — Сверка реестров НАВА / ФСА / ГНС КР")
    print("=" * 62)
    print(f"  Локально на этом ПК:   http://localhost:{port}")
    print(f"  Для других ПК в сети:  http://{local_ip}:{port}")
    print(f"  База данных SQLite:    {DB_PATH}")
    print("  Не закрывайте это окно, пока работаете с программой.")
    print("=" * 62)

    def _open_browser() -> None:
        time.sleep(1.8)
        webbrowser.open(f"http://localhost:{port}")

    if os.environ.get("KGVA_NO_BROWSER", "").lower() not in {"1", "true", "yes"}:
        threading.Thread(target=_open_browser, daemon=True).start()

    uvicorn.run(app, host=host, port=port, log_level="warning")


if __name__ == "__main__":
    main()
