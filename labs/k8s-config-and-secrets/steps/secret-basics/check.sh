cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl -n shop get secret demo-login -o jsonpath='{.data.password}' | base64 -d)
got=$(tr -d ' \n' < notes/password.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/password.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/password.txt says $got; that's not the decoded password."
echo "✓ Decoded. Anyone allowed to read a Secret can read its values."
