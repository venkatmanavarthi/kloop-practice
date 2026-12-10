cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
kubectl -n shop get serviceaccount reader >/dev/null 2>&1 || fail "There's no ServiceAccount reader in shop."
as=system:serviceaccount:shop:reader
for v in get list watch; do [ "$(kubectl auth can-i $v pods -n shop --as=$as)" = yes ] || fail "reader can't $v pods in shop."; done
[ "$(kubectl auth can-i delete pods -n shop --as=$as)" = no ] || fail "reader can delete pods. It should only read them."
[ "$(kubectl auth can-i get secrets -n shop --as=$as)" = no ] || fail "reader can read Secrets."
echo "✓ reader can read pods in shop, and do nothing else."
