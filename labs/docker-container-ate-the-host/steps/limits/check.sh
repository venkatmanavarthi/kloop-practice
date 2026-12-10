cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' limited 2>/dev/null)" = true ] || fail "There's no running container called limited."
[ "$(docker inspect -f '{{.HostConfig.Memory}}' limited)" = 67108864 ] || fail "limited's memory limit isn't 64 MB."
[ "$(docker inspect -f '{{.HostConfig.NanoCpus}}' limited)" = 500000000 ] || fail "limited's CPU limit isn't 0.5."
echo "✓ limited runs with 64 MB and half a CPU. docker stats shows it against those limits."
