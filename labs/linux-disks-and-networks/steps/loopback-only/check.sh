cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
ip=$(hostname -I | cut -d' ' -f1)
curl -s -m 3 "http://$ip:8080/" | grep -q ok || fail "http://$ip:8080/ doesn't answer. ss -ltn shows which address the API listens on."
grep -qE '^LISTEN=(0\.0\.0\.0)?:?8080$' config/api.conf || fail "It answers now, but config/api.conf would put it back on 127.0.0.1 at the next restart."
echo "✓ The API listens on every address, and config/api.conf says so."
