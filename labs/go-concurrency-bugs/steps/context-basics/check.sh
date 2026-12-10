cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
grep -q 'context deadline exceeded' notes/ctx-err.txt 2>/dev/null || fail "notes/ctx-err.txt doesn't hold what go run ./learn/ctxdemo prints."
echo "✓ The deadline passed first, so ctx.Err() is context.DeadlineExceeded."
