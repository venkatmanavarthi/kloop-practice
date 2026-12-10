cd /
python - <<'PY'
import sys
sys.path.insert(0, '/lab')
from decimal import Decimal
from shop.cart import add_item, total

cases = [([("apple", 3)], "0.30"), ([("fig", 3)], "5.97"), ([("apple", 7), ("pear", 3), ("melon", 1)], "4.94")]
for cart, want in cases:
    got = total(cart)
    if not isinstance(got, Decimal):
        print(f"✗ total({cart}) returned a {type(got).__name__} ({got!r}), not a Decimal.")
        sys.exit(1)
    if str(got) != want:
        print(f"✗ total({cart}) is {got}, expected {want}.")
        sys.exit(1)
PY
[ $? -eq 0 ] || exit 1
cd "$LAB_DIR"
out=$(bash ci.sh 2>&1) || { echo "✗ The totals are right, but the tests still fail:"; echo "$out" | tail -n 15; exit 1; }
echo "✓ Money stays exact: three apples cost 0.30."
