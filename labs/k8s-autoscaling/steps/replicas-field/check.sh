cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
cond() { kubectl -n shop get hpa "$1" -o jsonpath="{.status.conditions[?(@.type==\"$2\")].$3}" 2>/dev/null; }
# active HPA: waits up to 60s for the HPA to read its metrics (new pods take a moment to report).
active() { i=0; until [ "$(cond "$1" ScalingActive status)" = True ]; do i=$((i + 1)); [ $i -gt 30 ] && return 1; sleep 2; done; }
kubectl -n shop get hpa api >/dev/null 2>&1 || fail "The api HPA is gone. Keep it."
active api || fail "The api HPA isn't active: $(cond api ScalingActive message)"
i=0; until [ "$(kubectl -n shop get deploy api -o jsonpath='{.spec.replicas}')" -gt 1 ] 2>/dev/null; do
  i=$((i + 1)); [ $i -gt 20 ] && fail "The api is still on one replica: the HPA hasn't scaled it back up."; sleep 2; done
grep -qE '^  replicas:' k8s/api.yaml && fail "k8s/api.yaml still sets replicas: whatever number it says, every deploy overrides the HPA."
now=$(kubectl -n shop get deploy api -o jsonpath='{.spec.replicas}')
after=$(kubectl apply --dry-run=server -f k8s/api.yaml -o jsonpath='{.items[?(@.kind=="Deployment")].spec.replicas}' 2>&1)
[ "$after" = "$now" ] || fail "Applying k8s/api.yaml would still set the api to ${after} replica(s), from $now."
echo "✓ Deploying k8s/api.yaml leaves the api at the $now replicas the HPA chose."
