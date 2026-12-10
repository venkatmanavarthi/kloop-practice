cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
grep -q 'WEB_PORT' hello/compose.yaml || fail "hello/compose.yaml doesn't use \${WEB_PORT}."
grep -q '^WEB_PORT=8091' hello/.env 2>/dev/null || fail "hello/.env doesn't set WEB_PORT=8091."
docker port hello-web-1 80 2>/dev/null | grep -q ':8091$' || fail "hello-web-1 isn't published on 8091 yet: run docker compose up -d again."
echo "✓ Compose filled in WEB_PORT from hello/.env."
