cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
kubectl -n shop get pod alive >/dev/null 2>&1 || fail "There's no pod called alive in shop."
for i in $(seq 1 30); do n=$(kubectl -n shop get pod alive -o jsonpath='{.status.containerStatuses[0].restartCount}'); [ "${n:-0}" -ge 1 ] && break; sleep 2; done
[ "${n:-0}" -ge 1 ] || fail "alive hasn't been restarted yet. Does it have a livenessProbe that starts failing?"
echo "✓ The liveness probe failed, and the kubelet restarted alive ($n restarts)."
