set -e
cd "$LAB_DIR"
docker rm -f hello >/dev/null 2>&1 || true
docker run -d --name hello busybox:1.36 sleep 3600 >/dev/null
