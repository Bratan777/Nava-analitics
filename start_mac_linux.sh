#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "============================================================"
echo "  KG VA Analytics — Запуск аналитической платформы"
echo "============================================================"

if ! command -v python3 >/dev/null 2>&1; then
  echo "[ОШИБКА] python3 не найден. Установите Python 3.11+ и повторите запуск."
  exit 1
fi

if [ ! -x ".venv/bin/python3" ]; then
  echo "[1/3] Создание виртуального окружения..."
  python3 -m venv .venv
fi

echo "[2/3] Проверка и установка зависимостей..."
.venv/bin/pip install -q -r requirements.txt

echo "[3/3] Запуск сервера на порту 8080..."
echo "  Локально:           http://localhost:8080"
echo "  В локальной сети:   http://$(hostname -I 2>/dev/null | awk '{print $1}' || echo '<IP-ПК>'):8080"

if command -v open >/dev/null 2>&1; then
  (sleep 2 && open "http://localhost:8080") &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 2 && xdg-open "http://localhost:8080") &
fi

exec .venv/bin/uvicorn backend.main:app --host 0.0.0.0 --port 8080
