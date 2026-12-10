cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')
got=$(tr -d ' \n' < notes/node.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/node.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/node.txt says $got; that's not the node's name."
want=$(kubectl get pods -n kube-system --no-headers | wc -l)
got=$(tr -d ' \n' < notes/system-pods.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/system-pods.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/system-pods.txt says $got; that's not the number of pods in kube-system."
echo "✓ One node, and the cluster's own pods live in kube-system."
