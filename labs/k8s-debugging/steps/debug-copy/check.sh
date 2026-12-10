cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
pod() { kubectl -n shop get pods -l app="$1" --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}'; }
# token POD: the token the pod's init container generated (read from the node's copy of the emptyDir).
token() { cat /var/lib/kubelet/pods/"$(kubectl -n shop get pod "$1" -o jsonpath='{.metadata.uid}')"/volumes/kubernetes.io~empty-dir/runtime/token 2>/dev/null; }
# debugged POD: some ephemeral container in the pod has actually started. The kubelet reports
# ephemeral containers' status late, so ask the container runtime instead.
debugged() {
  uid=$(kubectl -n shop get pod "$1" -o jsonpath='{.metadata.uid}')
  for n in $(kubectl -n shop get pod "$1" -o jsonpath='{.spec.ephemeralContainers[*].name}'); do
    [ -n "$(crictl ps -a -q --label io.kubernetes.pod.uid="$uid" --name "^$n\$" 2>/dev/null)" ] && return 0
  done
  return 1
}
i=0; until kubectl -n shop rollout status deploy/ledger --timeout=2s >/dev/null 2>&1; do
  i=$((i + 1)); [ $i -gt 30 ] && fail "The ledger isn't running: $(kubectl -n shop get pods -l app=ledger --no-headers | awk '{print $1, $3}' | head -1)"; done
sleep 3
p=$(pod ledger)
[ "$(kubectl -n shop get pod "$p" -o jsonpath='{.status.containerStatuses[0].ready}')" = true ] || fail "The ledger pod isn't ready."
[ "$(kubectl -n shop get pod "$p" -o jsonpath='{.status.containerStatuses[0].state.running.startedAt}')" != "" ] || fail "The ledger container isn't running."
kubectl -n shop get pod ledger-debug >/dev/null 2>&1 && fail "The ledger runs, but your debug copy ledger-debug is still there. Delete it."
kubectl -n shop get pods -o name | grep -q 'ledger-debug' && fail "Delete your debug copies of the ledger."
echo "✓ The ledger finds its config, and no debug copy is left behind."
