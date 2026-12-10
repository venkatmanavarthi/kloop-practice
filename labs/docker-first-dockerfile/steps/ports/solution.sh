set -e
cd "$LAB_DIR"
./build.sh >/dev/null 2>&1
docker rm -f random-port >/dev/null 2>&1 || true
docker run -d --name random-port -P shop:v2 >/dev/null
sleep 1
