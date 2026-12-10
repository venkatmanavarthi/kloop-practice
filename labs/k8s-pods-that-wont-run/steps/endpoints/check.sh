cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl -n shop get endpoints web -o jsonpath='{.subsets[*].addresses[*].ip}' | wc -w)
got=$(tr -d ' \n' < notes/web-endpoints.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/web-endpoints.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/web-endpoints.txt says $got; that's not the number of web endpoints."
echo "✓ Every ready web pod is one endpoint of the Service."
