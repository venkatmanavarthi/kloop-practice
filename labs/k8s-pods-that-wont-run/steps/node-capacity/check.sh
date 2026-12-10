cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl get nodes -o jsonpath='{.items[0].status.allocatable.memory}')
got=$(tr -d ' \n' < notes/allocatable-memory.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/allocatable-memory.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/allocatable-memory.txt says $got; that's not the node's allocatable memory."
echo "✓ Pods on this node can request at most that much memory in total."
