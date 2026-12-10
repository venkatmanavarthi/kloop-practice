set -e
cd "$LAB_DIR"
docker rm -f local-only >/dev/null 2>&1 || true
docker run -d --name local-only -p 127.0.0.1:9100:80 busybox:1.36 httpd -f -p 80 -h /etc >/dev/null
sleep 1
