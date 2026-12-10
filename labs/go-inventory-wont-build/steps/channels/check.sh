cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
out=$(cd hello && timeout 20 go run . 2>&1) || fail "go run . in hello/ fails: $(echo "$out" | tail -n 3)"
echo "$out" | grep -q 'sum 55' || fail "The program doesn't print sum 55."
cat hello/*.go | grep -q 'go ' && cat hello/*.go | grep -q 'chan' || fail "Compute it in a goroutine (go ...) and send it over a channel (chan)."
echo "✓ A goroutine computed the sum and sent it over a channel."
