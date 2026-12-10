cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -f hello/compose.yaml ] || fail "There's no hello/compose.yaml."
[ "$(docker inspect -f '{{.State.Running}}' hello-web-1 2>/dev/null)" = true ] || fail "There's no running hello-web-1: run docker compose up -d in hello/."
wget -q -T 3 -O /dev/null http://localhost:8090/hostname 2>/dev/null || wget -q -T 3 -O /dev/null http://localhost:8090/ 2>/dev/null || fail "localhost:8090 doesn't answer."
echo "✓ Your own Compose project is up: hello-web-1 serves localhost:8090."
