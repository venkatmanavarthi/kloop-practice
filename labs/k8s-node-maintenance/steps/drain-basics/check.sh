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
old=0
for uid in $(cat /var/lib/lab/pods-before-drain 2>/dev/null); do
  kubectl -n shop get pods -o jsonpath='{range .items[*]}{.metadata.uid}{"\n"}{end}' | grep -qx "$uid" && old=$((old + 1))
done
[ "$old" -eq 0 ] || fail "$old shop pod(s) are the same ones as before: the node hasn't been drained."
echo "✓ Every pod was evicted and recreated, and the node is back in service."
