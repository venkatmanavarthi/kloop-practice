cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -f hello/go.mod ] || fail "There's no hello/go.mod. Run go mod init in hello/."
grep -q '^module example.com/hello$' hello/go.mod || fail "hello/go.mod's module path isn't example.com/hello."
out=$(cd hello && go run . 2>&1) || fail "go run . in hello/ fails: $(echo "$out" | head -n 3)"
[ -n "$out" ] || fail "The program prints nothing."
echo "✓ Your module builds and runs. It printed: $out"
