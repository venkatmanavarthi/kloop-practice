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
schedulable
kubectl -n shop get pdb search >/dev/null 2>&1 || fail "The search PDB is gone."
n=$(pdbstatus search expectedPods)
[ "$n" = 3 ] || fail "The search PDB selects ${n:-0} pods; search has 3."
a=$(pdbstatus search disruptionsAllowed)
[ "$a" = 1 ] || fail "The search PDB allows $a disruption(s); with 3 pods and at least 2 up, that's 1."
echo "✓ The search budget now counts all three search pods, and keeps two up."
