set -e
cd "$LAB_DIR"
./build.sh >/dev/null 2>&1
docker rm -f peek >/dev/null 2>&1 || true
docker run --name peek shop:v2 cat /www/index.html >/dev/null
