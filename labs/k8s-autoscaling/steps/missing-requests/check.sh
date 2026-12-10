cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
cond() { kubectl -n shop get hpa "$1" -o jsonpath="{.status.conditions[?(@.type==\"$2\")].$3}" 2>/dev/null; }
# active HPA: waits up to 60s for the HPA to read its metrics (new pods take a moment to report).
active() { i=0; until [ "$(cond "$1" ScalingActive status)" = True ]; do i=$((i + 1)); [ $i -gt 30 ] && return 1; sleep 2; done; }
kubectl -n shop get hpa search >/dev/null 2>&1 || fail "The search HPA is gone. Fix it rather than remove it."
kubectl -n shop get hpa search -o jsonpath='{.spec.metrics[*].resource.name}/{.spec.metrics[*].resource.target.type}' | grep -q 'cpu/Utilization' || fail "Keep the search HPA scaling on CPU utilization."
req=$(kubectl -n shop get deploy search -o jsonpath='{.spec.template.spec.containers[0].resources.requests.cpu}')
[ -n "$req" ] || fail "The search container still has no CPU request."
active search || fail "The search HPA still can't compute CPU utilization: $(cond search ScalingActive message)"
kubectl -n shop get hpa search -o jsonpath='{.status.currentMetrics[0].resource.current.averageUtilization}' | grep -q '[0-9]' || fail "The search HPA has no utilization reading yet."
echo "✓ With a ${req} CPU request, the search HPA reads $(kubectl -n shop get hpa search -o jsonpath='{.status.currentMetrics[0].resource.current.averageUtilization}')% utilization."
