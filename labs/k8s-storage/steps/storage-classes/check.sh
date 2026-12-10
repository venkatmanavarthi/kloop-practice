cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl get storageclass -o jsonpath='{range .items[?(@.metadata.annotations.storageclass\.kubernetes\.io/is-default-class=="true")]}{.metadata.name}{end}')
want=$(echo "$want")
got=$(tr -d ' \n' < notes/default-class.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/default-class.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/default-class.txt says $got; that's not the default StorageClass."
want=$(kubectl get storageclass "$(tr -d ' \n' < notes/default-class.txt)" -o jsonpath='{.reclaimPolicy}')
got=$(tr -d ' \n' < notes/reclaim.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/reclaim.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/reclaim.txt says $got; that's not its reclaim policy."
echo "✓ Claims without a class get $want, and its volumes are deleted with their claims."
