cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' shop-learn 2>/dev/null)" = true ] || fail "There's no running container called shop-learn."
wget -q -T 3 -O - http://localhost:8090/ >/dev/null 2>&1 || fail "localhost:8090 doesn't answer."
echo "✓ The shop runs from the image you built."
