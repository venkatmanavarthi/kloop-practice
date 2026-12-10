cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -f k8s/hello-pod.yaml ] || fail "There's no k8s/hello-pod.yaml."
kubectl -n shop wait --for=condition=Ready pod/hello --timeout=60s >/dev/null 2>&1 || fail "There's no running pod called hello in shop. kubectl -n shop describe pod hello says why."
echo "✓ hello is running. kubectl describe pod hello shows each step it took."
