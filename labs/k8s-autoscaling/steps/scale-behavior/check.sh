cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
cond() { kubectl -n shop get hpa "$1" -o jsonpath="{.status.conditions[?(@.type==\"$2\")].$3}" 2>/dev/null; }
# active HPA: waits up to 60s for the HPA to read its metrics (new pods take a moment to report).
active() { i=0; until [ "$(cond "$1" ScalingActive status)" = True ]; do i=$((i + 1)); [ $i -gt 30 ] && return 1; sleep 2; done; }
kubectl -n shop get hpa api >/dev/null 2>&1 || fail "The api HPA is gone."
w=$(kubectl -n shop get hpa api -o jsonpath='{.spec.behavior.scaleDown.stabilizationWindowSeconds}')
[ "$w" = 120 ] || fail "The scale-down stabilization window is ${w:-the default, 300} seconds; it should be 120."
p=$(kubectl -n shop get hpa api -o jsonpath='{range .spec.behavior.scaleDown.policies[*]}{.type}/{.value}/{.periodSeconds}{"\n"}{end}')
[ "$p" = "Pods/1/60" ] || fail "Scale-down policies are $(echo $p): there should be one, removing at most 1 pod per 60 seconds."
active api || fail "The api HPA isn't active: $(cond api ScalingActive message)"
echo "✓ The api scales down after 2 quiet minutes, one pod a minute."
