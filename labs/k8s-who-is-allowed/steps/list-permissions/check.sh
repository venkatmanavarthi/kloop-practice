cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(kubectl auth can-i --list -n shop --as=system:serviceaccount:shop:reader 2>/dev/null | awk '$1 == "pods"' | sed 's/.*\[\([^]]*\)\][[:space:]]*$/\1/' | tr ' ' '\n' | grep . | sort -u | paste -sd, -)
[ -n "$want" ] || fail "reader can't do anything with pods. Reset the step to set it up again."
got=$(tr -d ' \n' < notes/reader-verbs.txt 2>/dev/null)
[ "$got" = "$want" ] || fail "notes/reader-verbs.txt says ${got:-nothing}; can-i --list says $want."
echo "✓ reader may $want pods, and nothing more."
