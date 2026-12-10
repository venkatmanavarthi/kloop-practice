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
[ "$(kubectl -n shop get deploy pricing -o jsonpath='{.spec.template.spec.securityContext.runAsNonRoot}')" = true ] || fail "pricing no longer has runAsNonRoot: true. Keep the pod hardened."
p=$(pod pricing)
[ -n "$p" ] || fail "There's no running pricing pod."
debugged "$p" || fail "No debug container has started in $p. kubectl -n shop describe pod $p shows why."
want=$(token "$p"); got=$(tr -d ' \n' < notes/token.txt 2>/dev/null)
[ "$got" = "$want" ] || fail "notes/token.txt doesn't hold the new pricing pod's token."
echo "✓ You debugged a non-root pod as its own user, and it stayed hardened."
