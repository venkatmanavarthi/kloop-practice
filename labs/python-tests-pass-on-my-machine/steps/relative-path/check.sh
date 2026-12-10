for dir in / /tmp; do
  out=$(cd "$dir" && python -c "import sys; sys.path.insert(0, '/lab'); from shop.prices import load_prices; print(load_prices()['fig'])" 2>&1)
  if [ "$out" != "1.99" ]; then
    echo "✗ Loading the prices from $dir fails:"
    echo "$out" | tail -n 4
    exit 1
  fi
done
cd "$LAB_DIR"
if ! out=$(bash ci.sh 2>&1); then
  echo "✗ The prices load, but the tests fail when run like CI (./ci.sh):"
  echo "$out" | tail -n 15
  exit 1
fi
echo "✓ The prices load from any directory, and the tests pass the way CI runs them."
