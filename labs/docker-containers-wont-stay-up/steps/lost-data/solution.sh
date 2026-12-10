set -e
cd "$LAB_DIR"
cat > run.sh <<'EOF'
#!/bin/sh
# Starts the shop: the orders database, then the API in front of it.
set -e
cd "$(dirname "$0")"
docker rm -f api db >/dev/null 2>&1 || true
docker network create shop >/dev/null 2>&1 || true
docker run -d --name db --network shop --restart unless-stopped -v shop-data:/data shop-db >/dev/null
docker run -d --name api --network shop --restart unless-stopped \
  -p 8080:8080 \
  -e LISTEN=0.0.0.0:8080 \
  -v "$PWD/config:/etc/shop:ro" \
  shop-api >/dev/null
echo "Started db and api. Try: wget -qO- localhost:8080/health"
EOF
chmod +x run.sh
