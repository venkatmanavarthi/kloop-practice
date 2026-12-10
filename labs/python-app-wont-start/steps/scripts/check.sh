cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -f hello.sh ] || fail "There's no hello.sh."
out=$(./hello.sh 2>&1) || fail "./hello.sh fails: $out"
echo "$out" | grep -q hello || fail "./hello.sh doesn't print hello."
head -n 1 hello.sh | grep -q '^#!' || fail "hello.sh has no shebang line."
echo "✓ ./hello.sh runs."
