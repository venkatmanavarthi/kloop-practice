set -e
cd "$LAB_DIR"
for i in 1 2 3 4; do docker pull -q busybox:1.36 >/dev/null 2>&1 && break; [ $i = 4 ] && docker pull -q busybox:1.36; sleep 5; done
docker build -q -t shop-api api >/dev/null
docker build -q -t shop-db db >/dev/null
chmod +x run.sh
