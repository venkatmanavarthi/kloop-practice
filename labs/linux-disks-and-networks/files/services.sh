#!/bin/bash
# Starts the shop's services: the API (from config/api.conf) and the database.
cd "$(dirname "$0")"
. config/api.conf
pkill -f '[h]ttpd -f -p' 2>/dev/null; pkill -f '[n]c -lk 127.0.0.1 5432' 2>/dev/null; sleep 0.3
setsid busybox httpd -f -p "$LISTEN" -h /lab/www >/dev/null 2>&1 </dev/null &
setsid nc -lk 127.0.0.1 5432 >/dev/null 2>&1 </dev/null &
sleep 0.3
echo "api listening on $LISTEN; db on 127.0.0.1:5432"
