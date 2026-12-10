cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
grep -q 'Client.Timeout exceeded' notes/client-timeout.txt 2>/dev/null || fail "notes/client-timeout.txt doesn't hold the error go run ./learn/slowclient prints."
echo "✓ With a Timeout, the client gave up after a second instead of waiting forever."
