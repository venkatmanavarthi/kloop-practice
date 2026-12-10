cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
curl -s -m 3 localhost:8080/ | grep -q Welcome || fail "localhost:8080 doesn't serve the shop: $(curl -s -m 3 localhost:8080/ | head -n 1)"
pgrep -f '[w]ww-old' >/dev/null && fail "The maintenance server is still running."
[ -f run/web.pid ] && kill -0 "$(cat run/web.pid)" 2>/dev/null || fail "The site answers, but not from a server started by ./services.sh (run/web.pid)."
echo "✓ The shop is back, run by ./services.sh."
