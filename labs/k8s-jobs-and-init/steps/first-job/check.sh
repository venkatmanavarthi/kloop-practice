cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
kubectl -n shop get job hello-job >/dev/null 2>&1 || fail "There's no Job called hello-job in shop."
kubectl -n shop wait --for=condition=Complete job/hello-job --timeout=60s >/dev/null 2>&1 || fail "hello-job hasn't completed: $(kubectl -n shop get job hello-job --no-headers)"
echo "✓ hello-job ran to completion."
