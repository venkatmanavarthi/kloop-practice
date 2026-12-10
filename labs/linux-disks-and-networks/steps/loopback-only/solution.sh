set -e
cd "$LAB_DIR"
sed -i 's/^LISTEN=.*/LISTEN=0.0.0.0:8080/' config/api.conf
./services.sh >/dev/null
