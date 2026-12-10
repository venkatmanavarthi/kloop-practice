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
settled
kubectl -n shop get pdb payments >/dev/null 2>&1 || fail "The payments PDB is gone. Without it, a drain takes both payments pods at once."
n=$(pdbstatus payments expectedPods)
[ "$n" = 2 ] || fail "The payments PDB selects ${n:-0} pods; payments has 2."
a=$(pdbstatus payments disruptionsAllowed)
[ "$a" = 0 ] && fail "The payments PDB still allows 0 disruptions: no drain can ever get past it."
[ "$a" = 1 ] || fail "The payments PDB allows $a disruptions: a drain could take both payments pods at once."
evictable "$(pod payments)" || fail "Evicting a payments pod is still refused."
echo "✓ Drains can move payments one pod at a time."
