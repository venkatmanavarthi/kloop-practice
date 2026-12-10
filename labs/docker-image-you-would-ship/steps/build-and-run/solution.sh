set -e
cd "$LAB_DIR"
docker build -q -t shop app >/dev/null
docker rm -f shop-learn >/dev/null 2>&1 || true
docker run -d --name shop-learn -p 8090:8080 shop >/dev/null
sleep 2
