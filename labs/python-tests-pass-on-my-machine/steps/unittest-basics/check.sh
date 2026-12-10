cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -f tests/test_learn.py ] || fail "There's no tests/test_learn.py."
out=$(python -m unittest tests.test_learn -v 2>&1) || fail "tests/test_learn.py fails: $(echo "$out" | tail -n 3)"
echo "$out" | grep -qE 'Ran [1-9]' || fail "tests/test_learn.py has no tests. Methods must start with test."
echo "✓ $(echo "$out" | grep -E 'Ran [0-9]+') of yours, and they pass."
