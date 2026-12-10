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
[ "$(kubectl -n shop get svc pricing -o jsonpath='{.spec.ports[0].port}')" = 80 ] || fail "The pricing Service should still be on port 80."
i=0; until kubectl -n shop exec deploy/shopper -- wget -qO- -T 3 http://pricing 2>/dev/null | grep -q 'Name: pricing'; do
  i=$((i + 1)); [ $i -gt 5 ] && fail "shopper still can't reach http://pricing: $(kubectl -n shop exec deploy/shopper -- wget -qO- -T 3 http://pricing 2>&1 | grep -v '^command terminated' | tail -1)"; sleep 2; done
echo "✓ http://pricing reaches the app, on the port it really listens on."
