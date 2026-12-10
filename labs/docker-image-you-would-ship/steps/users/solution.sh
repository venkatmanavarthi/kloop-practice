set -e
cd "$LAB_DIR"
docker rm -f as-nobody >/dev/null 2>&1 || true
docker run --name as-nobody --user 65534 busybox:1.36 id >/dev/null
