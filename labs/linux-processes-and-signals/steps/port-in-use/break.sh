set -e
cd "$LAB_DIR"
./services.sh stop web >/dev/null
setsid busybox httpd -f -p 8080 -h /lab/www-old >/dev/null 2>&1 </dev/null &
sleep 0.5
