cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' local-only 2>/dev/null)" = true ] || fail "There's no running container called local-only."
wget -q -T 3 -O /dev/null http://127.0.0.1:9100/hostname 2>/dev/null || fail "127.0.0.1:9100 doesn't answer."
wget -q -T 3 -O /dev/null "http://$(hostname -i | cut -d' ' -f1):9100/hostname" 2>/dev/null && fail "Port 9100 answers on the host's network address too."
echo "✓ local-only answers on 127.0.0.1 only."
