cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker inspect as-nobody >/dev/null 2>&1 || fail "There's no container called as-nobody (docker ps -a)."
docker logs as-nobody 2>&1 | grep -q 'uid=65534' || fail "as-nobody's output doesn't show uid=65534: $(docker logs as-nobody 2>&1 | head -n 1)"
echo "✓ as-nobody ran as uid 65534, not root."
