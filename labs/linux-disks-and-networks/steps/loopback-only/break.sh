set -e
cd "$LAB_DIR"
cat > config/api.conf <<'EOF'
# Where the API listens: ADDRESS:PORT
LISTEN=127.0.0.1:8080
EOF
./services.sh >/dev/null
