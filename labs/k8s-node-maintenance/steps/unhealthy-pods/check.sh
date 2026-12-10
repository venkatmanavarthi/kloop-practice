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
kubectl -n shop get pdb ledger >/dev/null 2>&1 || fail "The ledger PDB is gone."
n=$(pdbstatus ledger expectedPods)
[ "$n" = 3 ] || fail "The ledger PDB selects ${n:-0} pods; the ledger has 3."
i=0; until kubectl -n shop get pod ledger-0 -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}' | grep -q True; do i=$((i + 1)); [ $i -gt 30 ] && fail "ledger-0 isn't Ready."; sleep 2; done
evictable ledger-0 && fail "The healthy ledger-0 can be evicted while the other two are down: the budget no longer protects the ledger."
for p in ledger-1 ledger-2; do
  kubectl -n shop get pod "$p" -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}' | grep -q True && continue
  evictable "$p" || fail "Evicting the broken $p is still refused: a drain would stay stuck on it."
done
echo "✓ Drains can evict the broken ledger pods, and the budget still guards the healthy one."
