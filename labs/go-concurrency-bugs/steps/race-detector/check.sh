cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
out=$(go test -race -count=3 ./learn/counter 2>&1) || fail "go test -race ./learn/counter fails: $(echo "$out" | grep -E 'DATA RACE|want' | head -n 2)"
echo "✓ No races: every view is counted."
