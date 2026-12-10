cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
node=$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')
[ "$(kubectl get node "$node" -o jsonpath='{.metadata.labels.lab-zone}')" = practice ] || fail "The node has no label lab-zone=practice."
t=$(kubectl get node "$node" -o jsonpath='{range .spec.taints[*]}{.key}{"\n"}{end}')
got=$(cat notes/taints.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/taints.txt is empty."
if [ -z "$t" ]; then echo "$got" | grep -qi none || fail "The node has no taints; write none."
else for k in $t; do echo "$got" | grep -qF "$k" || fail "notes/taints.txt is missing the taint $k."; done; fi
echo "✓ The node is labelled, and you know what repels pods from it."
