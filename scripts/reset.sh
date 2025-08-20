#!/bin/bash

# Helper: choose docker compose vs docker-compose
compose_cmd="docker compose"
if ! docker compose version >/dev/null 2>&1; then
  compose_cmd="docker-compose"
fi

echo "[!] Stopping and removing containers + volumes..."
$compose_cmd down -v

echo "[!] Removing orphaned volumes..."
docker volume prune -f

echo "[✓] Reset complete. Now run: ./scripts/start.sh"