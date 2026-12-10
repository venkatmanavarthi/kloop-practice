cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
wget -q -T 3 -O - http://localhost:8091/ 2>/dev/null | grep -qF "$(head -n 1 hello/site/index.html 2>/dev/null)" && [ -s hello/site/index.html ] || fail "localhost:8091/ doesn't serve hello/site/index.html."
docker inspect -f '{{range .Mounts}}{{.Source}} {{end}}' hello-web-1 | grep -q 'hello/site' || fail "hello-web-1 doesn't mount hello/site."
echo "✓ hello/site is mounted into the service and served."
