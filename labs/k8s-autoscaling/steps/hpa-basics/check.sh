cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
cond() { kubectl -n shop get hpa "$1" -o jsonpath="{.status.conditions[?(@.type==\"$2\")].$3}" 2>/dev/null; }
# active HPA: waits up to 60s for the HPA to read its metrics (new pods take a moment to report).
active() { i=0; until [ "$(cond "$1" ScalingActive status)" = True ]; do i=$((i + 1)); [ $i -gt 30 ] && return 1; sleep 2; done; }
kubectl -n shop get hpa api >/dev/null 2>&1 || fail "There's no HPA called api in the shop namespace."
[ "$(kubectl -n shop get hpa api -o jsonpath='{.spec.scaleTargetRef.kind}/{.spec.scaleTargetRef.name}')" = Deployment/api ] || fail "The api HPA should scale the Deployment api."
[ "$(kubectl -n shop get hpa api -o jsonpath='{.spec.minReplicas}/{.spec.maxReplicas}')" = 1/4 ] || fail "The api HPA should scale between 1 and 4 replicas."
kubectl -n shop get hpa api -o jsonpath='{.spec.metrics[*].resource.name}={.spec.metrics[*].resource.target.averageUtilization}' | grep -q 'cpu=50' || fail "The api HPA should aim for 50% CPU utilization."
active api || fail "The api HPA can't read its metrics: $(cond api ScalingActive message)"
i=0; until [ "$(kubectl -n shop get deploy api -o jsonpath='{.spec.replicas}')" -gt 1 ] 2>/dev/null; do
  i=$((i + 1)); [ $i -gt 20 ] && fail "The api HPA hasn't scaled the api up yet. kubectl -n shop describe hpa api"; sleep 2; done
echo "✓ The HPA saw the api above 50% CPU and scaled it to $(kubectl -n shop get deploy api -o jsonpath='{.spec.replicas}') replicas."
