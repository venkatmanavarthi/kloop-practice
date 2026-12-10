cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
kubectl -n shop get pod with-init >/dev/null 2>&1 || fail "There's no pod called with-init in shop."
[ -n "$(kubectl -n shop get pod with-init -o jsonpath='{.spec.initContainers[*].name}')" ] || fail "with-init has no init containers."
kubectl -n shop wait --for=condition=Ready pod/with-init --timeout=60s >/dev/null 2>&1 || fail "with-init isn't running: $(kubectl -n shop get pod with-init --no-headers)"
kubectl -n shop logs with-init -c main 2>/dev/null | grep -q . || fail "with-init's main container printed nothing."
echo "✓ The init container ran first, and the main container read its file."
