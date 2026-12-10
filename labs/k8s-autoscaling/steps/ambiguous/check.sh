cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
cond() { kubectl -n shop get hpa "$1" -o jsonpath="{.status.conditions[?(@.type==\"$2\")].$3}" 2>/dev/null; }
# active HPA: waits up to 60s for the HPA to read its metrics (new pods take a moment to report).
active() { i=0; until [ "$(cond "$1" ScalingActive status)" = True ]; do i=$((i + 1)); [ $i -gt 30 ] && return 1; sleep 2; done; }
n=$(kubectl -n shop get hpa -o jsonpath='{range .items[?(@.spec.scaleTargetRef.name=="api")]}{.metadata.name}{"\n"}{end}' | grep -c .)
[ "$n" -eq 1 ] || fail "$n HPAs target the api Deployment. There should be exactly one."
h=$(kubectl -n shop get hpa -o jsonpath='{range .items[?(@.spec.scaleTargetRef.name=="api")]}{.metadata.name}{end}')
m=$(kubectl -n shop get hpa "$h" -o jsonpath='{.spec.metrics[*].resource.name}')
echo "$m" | grep -qw cpu || fail "The $h HPA no longer scales on CPU."
echo "$m" | grep -qw memory || fail "The $h HPA doesn't scale on memory, which the second HPA was added for."
active "$h" || fail "The $h HPA isn't active: $(cond "$h" ScalingActive message)"
echo "✓ One HPA scales the api, on both CPU and memory."
