#!/bin/bash

# Helper: choose docker compose vs docker-compose
compose_cmd="docker compose"
if ! docker compose version >/dev/null 2>&1; then
  compose_cmd="docker-compose"
fi

echo "[+] Starting  Monitoring Demo with $compose_cmd ..."
$compose_cmd up -d

echo "[+] Waiting 20s for MySQL to be ready..."
sleep 20

echo "[+] Quick SQL health check (status counts):"
docker exec -i mp_mysql mysql -uroot -prootpw -e "USE monie_demo; SELECT status, COUNT(*) AS cnt FROM transactions GROUP BY status;" || true

echo "[+] URLs:"
echo "    Prometheus:   http://localhost:9090"
echo "    Grafana:      http://localhost:3000  (login admin/admin)"
echo "    Exporter:     http://localhost:9104/metrics"
echo "    MySQL:        Port 3306 is exposed for connections"