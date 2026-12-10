set -e
cd "$LAB_DIR"
cat > run.sh <<'EOF'
#!/bin/sh
# Starts the shop's web container. Edit it, then run ./run.sh again.
cd "$(dirname "$0")"
docker run -d --name web -p 8080:80 -e SHOP_NAME="Corner Shop" -v "$PWD/specials:/www/specials:ro" shop-web
EOF
chmod +x run.sh
