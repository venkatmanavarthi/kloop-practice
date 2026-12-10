set -e
cd "$LAB_DIR"
./run.sh >/dev/null
sleep 2
docker rm -f probe >/dev/null 2>&1 || true
docker run --name probe --network shop busybox:1.36 wget -qO- -T 3 http://api:8080/health >/dev/null
