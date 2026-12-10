cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl -n shop get deploy api -o jsonpath='{.metadata.annotations.deployment\.kubernetes\.io/revision}')
got=$(tr -d ' \n' < notes/revision.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/revision.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/revision.txt says $got; that's not api's current revision."
echo "✓ That's the revision api runs now; the ones before it are still there to roll back to."
