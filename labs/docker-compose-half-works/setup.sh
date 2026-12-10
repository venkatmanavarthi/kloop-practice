set -e
cd "$LAB_DIR"
docker pull -q busybox:1.36 >/dev/null
docker compose build -q
