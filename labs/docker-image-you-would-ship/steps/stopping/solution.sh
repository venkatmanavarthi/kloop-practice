set -e
cd "$LAB_DIR"
docker rm -f sleeper-init >/dev/null 2>&1 || true
docker run -d --name sleeper-init --init busybox:1.36 sleep 600 >/dev/null
