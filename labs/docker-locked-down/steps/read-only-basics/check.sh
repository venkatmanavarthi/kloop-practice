cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' scratchpad 2>/dev/null)" = true ] || fail "There's no running container called scratchpad."
[ "$(docker inspect -f '{{.HostConfig.ReadonlyRootfs}}' scratchpad)" = true ] || fail "scratchpad's root isn't read-only."
docker exec scratchpad test -f /work/ok || fail "scratchpad has no /work/ok."
docker exec scratchpad touch /etc/x 2>/dev/null && fail "scratchpad can write to /etc."
echo "✓ scratchpad can write only to its tmpfs."
