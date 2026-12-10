cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' demo 2>/dev/null)" = true ] || fail "There's no running container called demo."
wget -q -T 3 -O - http://localhost:9090/hostname >/dev/null 2>&1 || fail "localhost:9090/hostname doesn't answer."
echo "✓ localhost:9090 reaches the server inside the demo container."
