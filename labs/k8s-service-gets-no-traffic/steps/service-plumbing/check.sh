cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl -n catalog get endpoints catalog -o jsonpath='{.subsets[0].ports[0].port}')
got=$(tr -d ' \n' < notes/target-port.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/target-port.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/target-port.txt says $got; that's not the port in the endpoints."
want=$(kubectl -n catalog get endpoints catalog -o jsonpath='{.subsets[*].addresses[*].ip}' | wc -w)
got=$(tr -d ' \n' < notes/endpoints.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/endpoints.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/endpoints.txt says $got; that's not the number of endpoints."
echo "✓ The Service forwards to each matching pod, on its targetPort."
