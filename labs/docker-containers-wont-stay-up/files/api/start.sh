#!/bin/sh
# The shop API: health at /health, orders (fetched from the db) at /cgi-bin/orders.
CONF=/etc/shop/api.conf
if [ ! -f "$CONF" ]; then
  echo "fatal: config file $CONF not found" >&2
  exit 1
fi
. "$CONF"
PORT=${LISTEN:-0.0.0.0:8080}
ROOT=/srv/www
echo "api: listening on $PORT, orders from $DB_URL"

httpd -f -p "$PORT" -h "$ROOT" &
server=$!
trap 'kill -TERM "$server"' TERM INT
wait "$server"
