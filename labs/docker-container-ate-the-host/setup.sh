set -e
cd "$LAB_DIR"
chmod +x run.sh
for i in 1 2 3 4; do docker pull -q busybox:1.36 >/dev/null 2>&1 && break; [ $i = 4 ] && docker pull -q busybox:1.36; sleep 5; done
for s in worker api ticker; do docker build -q -t shop-$s $s >/dev/null; done
./run.sh >/dev/null
