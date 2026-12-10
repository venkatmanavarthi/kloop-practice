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
  --cap-add CHOWN --cap-add SETUID --cap-add SETGID \
  -v "$PWD/secrets/db_password:/run/secrets/db_password:ro" -e DB_PASSWORD_FILE=/run/secrets/db_password \
  -p 8080:8080 \
  -p 127.0.0.1:9000:9000 \
  shop >/dev/null
EOF
chmod +x run.sh
./run.sh
