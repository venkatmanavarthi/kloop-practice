set -e
cd "$LAB_DIR"
docker rm -f limited >/dev/null 2>&1 || true
docker run -d --name limited --restart unless-stopped --memory 64m --cpus 0.5 busybox:1.36 sleep 3600 >/dev/null
