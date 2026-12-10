set -e
cd "$LAB_DIR"
chmod +x run.sh
docker pull -q busybox:1.36 >/dev/null
for s in worker api ticker; do docker build -q -t shop-$s $s >/dev/null; done
./run.sh >/dev/null
