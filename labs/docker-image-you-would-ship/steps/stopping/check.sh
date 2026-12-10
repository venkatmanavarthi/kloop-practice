cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' sleeper-init 2>/dev/null)" = true ] || fail "There's no running container called sleeper-init."
[ "$(docker inspect -f '{{.HostConfig.Init}}' sleeper-init)" = true ] || fail "sleeper-init wasn't started with --init."
echo "✓ sleeper-init runs under a small init that forwards SIGTERM."
