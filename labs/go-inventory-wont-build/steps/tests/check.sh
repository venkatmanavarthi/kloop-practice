cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
ls hello/*_test.go >/dev/null 2>&1 || fail "There's no _test.go file in hello/."
out=$(cd hello && go test -v -count=1 ./... 2>&1) || fail "go test fails in hello/: $(echo "$out" | grep -E 'FAIL|Error|error' | head -n 3)"
echo "$out" | grep -q -- '--- PASS' || fail "go test ran no tests. Test functions are named TestXxx(t *testing.T)."
echo "✓ Your tests pass: $(echo "$out" | grep -c -- '--- PASS') test(s)."
