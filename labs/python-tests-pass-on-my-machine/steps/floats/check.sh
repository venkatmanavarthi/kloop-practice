cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(tr -d ' \n' < notes/float.txt 2>/dev/null)" = 0.30000000000000004 ] || fail "notes/float.txt doesn't hold what python3 prints for 0.1 + 0.2."
echo "✓ 0.1 + 0.2 isn't 0.3 in floating point. Keep that in mind for the next step."
