set -e
cd "$LAB_DIR"
docker pull -q busybox:1.36 >/dev/null
docker build -q -t shop-api api >/dev/null
docker build -q -t shop-db db >/dev/null
chmod +x run.sh
