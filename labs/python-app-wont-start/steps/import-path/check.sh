cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(cd / && python3 -c 'import json; print(json.__file__)')
got=$(tr -d ' \n' < notes/json-path.txt 2>/dev/null)
[ "$got" = "$want" ] || fail "notes/json-path.txt says ${got:-nothing}; that's not where json comes from."
echo "✓ json comes from the standard library: $want."
