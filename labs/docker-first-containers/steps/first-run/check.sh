cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' hello 2>/dev/null)" = true ] || fail "There's no running container called hello."
echo "✓ Your first container is running. docker ps lists it."
