cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -s notes/learn-lock.txt ] || fail "notes/learn-lock.txt is empty."
grep -qx 'textfmt==2.0' notes/learn-lock.txt || fail "notes/learn-lock.txt doesn't pin textfmt==2.0."
grep -qx 'colorlib==1.0' notes/learn-lock.txt || fail "notes/learn-lock.txt doesn't pin colorlib, which textfmt needs."
echo "✓ The lock pins textfmt and its dependency."
