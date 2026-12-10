set -e
cd "$LAB_DIR"
cat > app/start.sh <<'EOF'
#!/bin/sh
# Logs the start, then runs the web server.
set -e
. ./config/app.env
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) start $APP_NAME" >> data/starts.log
httpd -f -p 8080 -h site
EOF
chmod +x app/start.sh
