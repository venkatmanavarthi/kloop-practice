cd /
python - <<'PY'
import sys
sys.path.insert(0, '/lab')
from shop.cart import add_item

first = add_item("apple", 3)
second = add_item("pear")
if first != [("apple", 3)] or second != [("pear", 1)]:
    print("✗ Two calls without a cart share one: the second call returned", second)
    sys.exit(1)
mine = [("fig", 1)]
if add_item("melon", 2, mine) is not mine or mine != [("fig", 1), ("melon", 2)]:
    print("✗ add_item should still add to a cart you pass in, and return that same cart.")
    sys.exit(1)
PY
[ $? -eq 0 ] || exit 1
cd "$LAB_DIR"
out=$(bash ci.sh 2>&1) || { echo "✗ add_item is fixed, but the tests still fail:"; echo "$out" | tail -n 15; exit 1; }
echo "✓ Each call gets its own cart, and the tests pass in any order."
