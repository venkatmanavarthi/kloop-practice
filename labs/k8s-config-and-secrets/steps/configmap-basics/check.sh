cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
m=$(kubectl -n shop get configmap greeting -o jsonpath='{.data.message}' 2>/dev/null)
[ -n "$m" ] || fail "There's no ConfigMap greeting with a message key in shop."
kubectl -n shop get pod greeter >/dev/null 2>&1 || fail "There's no pod called greeter in shop."
kubectl -n shop get pod greeter -o jsonpath='{.spec.containers[*].env[*].valueFrom.configMapKeyRef.name}' | grep -qw greeting || fail "greeter doesn't read the greeting ConfigMap with configMapKeyRef."
for i in $(seq 1 20); do kubectl -n shop logs greeter 2>/dev/null | grep -qF "$m" && break; sleep 2; done
kubectl -n shop logs greeter 2>/dev/null | grep -qF "$m" || fail "greeter's logs don't show the message: $(kubectl -n shop logs greeter 2>&1 | tail -n 1)"
echo "✓ greeter got its message from the ConfigMap."
