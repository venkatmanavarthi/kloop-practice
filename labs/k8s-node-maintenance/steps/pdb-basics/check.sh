cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
node=$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')
# schedulable: the node must be back in service after every step.
schedulable() { [ "$(kubectl get node "$node" -o jsonpath='{.spec.unschedulable}')" != true ] || fail "The node is still cordoned (SchedulingDisabled). Uncordon it when maintenance is done."; }
# settled: every Deployment in shop rolled out (waits up to 75s in all).
settled() {
  end=$(( $(date +%s) + 75 ))
  for d in $(kubectl -n shop get deploy -o jsonpath='{.items[*].metadata.name}'); do
    left=$(( end - $(date +%s) )); [ $left -lt 1 ] && left=1
    kubectl -n shop rollout status deploy/"$d" --timeout=${left}s >/dev/null 2>&1 || fail "deploy/$d isn't fully available: $(kubectl -n shop get deploy "$d" --no-headers)"
  done
}
# evictable POD: would the API allow evicting this pod right now? (A dry run: nothing is evicted.)
evictable() {
  printf '{"apiVersion":"policy/v1","kind":"Eviction","metadata":{"name":"%s","namespace":"shop"}}' "$1" > /tmp/.eviction.json
  kubectl create --raw "/api/v1/namespaces/shop/pods/$1/eviction?dryRun=All" -f /tmp/.eviction.json >/dev/null 2>&1
}
pod() { kubectl -n shop get pods -l app="$1" --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}'; }
# pdbstatus NAME FIELD: waits for the PDB controller to have looked at the PDB's latest spec.
pdbstatus() {
  i=0; until [ "$(kubectl -n shop get pdb "$1" -o jsonpath='{.status.observedGeneration}')" = "$(kubectl -n shop get pdb "$1" -o jsonpath='{.metadata.generation}')" ]; do i=$((i + 1)); [ $i -gt 10 ] && break; sleep 1; done
  sleep 1; kubectl -n shop get pdb "$1" -o jsonpath="{.status.$2}"
}
kubectl -n shop get pdb checkout >/dev/null 2>&1 || fail "There's no PodDisruptionBudget called checkout in shop."
n=$(pdbstatus checkout expectedPods)
[ "$n" = 3 ] || fail "The checkout PDB selects ${n:-0} pods; checkout has 3."
a=$(pdbstatus checkout disruptionsAllowed)
[ "$a" = 1 ] || fail "The checkout PDB allows $a disruption(s) at a time; it should allow exactly 1."
evictable "$(pod checkout)" || fail "Evicting a checkout pod is refused, though the budget should allow one."
schedulable
echo "✓ Drains may take checkout pods one at a time, never all three."
