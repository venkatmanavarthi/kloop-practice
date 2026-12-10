cd "$LAB_DIR"
cat > app/start.sh <<'EOF'
#!/bin/sh
# Logs the start, then runs the web server and passes stop signals on to it.
set -e
. ./config/app.env
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) start $APP_NAME" >> data/starts.log
httpd -f -p 8080 -h site &
server=$!
# As PID 1, this shell gets no default signal handling: forward SIGTERM to the server ourselves.
trap 'kill -TERM "$server"' TERM INT
wait "$server"
EOF
chmod +x app/start.sh
