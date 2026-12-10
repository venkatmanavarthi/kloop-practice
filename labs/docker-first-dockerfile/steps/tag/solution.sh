set -e
cd "$LAB_DIR"
./build.sh >/dev/null 2>&1
docker tag shop:v2 shop:stable
