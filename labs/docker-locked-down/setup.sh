set -e
cd "$LAB_DIR"
chmod +x run.sh
docker pull -q busybox:1.36 >/dev/null
docker build -q -t shop app >/dev/null
./run.sh
