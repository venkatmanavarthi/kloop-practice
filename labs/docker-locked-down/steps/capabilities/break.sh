set -e
cd "$LAB_DIR"
cat > run.sh <<'EOF'
#!/bin/sh
# (Re)starts the shop. Edit it, then run ./run.sh again.
cd "$(dirname "$0")"
docker rm -f shop >/dev/null 2>&1
docker run -d --name shop \
  --init \
  --read-only \
  --tmpfs /tmp --tmpfs /var/cache/shop \
  --cap-drop ALL \
  -e DB_PASSWORD=pg-7Hq2x \
  -p 8080:8080 \
  -p 9000:9000 \
  shop >/dev/null
EOF
chmod +x run.sh
./run.sh
