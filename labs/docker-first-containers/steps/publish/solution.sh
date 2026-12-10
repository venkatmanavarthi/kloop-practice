set -e
cd "$LAB_DIR"
docker rm -f demo >/dev/null 2>&1 || true
docker run -d --name demo -p 9090:80 busybox:1.36 httpd -f -p 80 -h /etc >/dev/null
sleep 1
