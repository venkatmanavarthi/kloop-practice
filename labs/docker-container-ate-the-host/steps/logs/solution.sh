set -e
cd "$LAB_DIR"
cat > run.sh <<'EOF'
#!/bin/sh
# (Re)starts the shop's containers. Edit it, then run ./run.sh again.
docker rm -f worker api ticker >/dev/null 2>&1
docker run -d --name worker --memory 64m --memory-swap 64m --shm-size 256m -e BATCH_MB=32 shop-worker >/dev/null
docker run -d --name api --cpus 1 -p 8080:80 shop-api >/dev/null
docker run -d --name ticker --log-opt max-size=1m --log-opt max-file=3 shop-ticker >/dev/null
docker ps --format '{{.Names}}: {{.Status}}'
EOF
chmod +x run.sh
./run.sh >/dev/null
