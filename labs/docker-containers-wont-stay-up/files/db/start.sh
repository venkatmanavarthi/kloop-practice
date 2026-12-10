#!/bin/sh
# A tiny orders "database": /data/orders.json, created with one order on first start.
mkdir -p /data
[ -f /data/orders.json ] || echo '[{"id": 1, "item": "apple", "qty": 3}]' > /data/orders.json
PORT=8081
ROOT=/data
echo "db: serving /data on $PORT"

httpd -f -p "$PORT" -h "$ROOT" &
server=$!
trap 'kill -TERM "$server"' TERM INT
wait "$server"
