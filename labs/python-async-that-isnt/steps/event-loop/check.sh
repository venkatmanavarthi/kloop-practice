cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -f learn/together.py ] || fail "There's no learn/together.py."
grep -q 'asyncio.sleep' learn/together.py || fail "learn/together.py should wait with asyncio.sleep."
s=$(cut -d' ' -f1 /proc/uptime)
out=$(timeout 20 python learn/together.py 2>&1) || fail "python learn/together.py fails: $(echo "$out" | tail -n 2)"
e=$(cut -d' ' -f1 /proc/uptime)
ms=$(awk "BEGIN {print int(($e - $s) * 1000)}")
[ "$(grep -c 'asyncio.sleep(1' learn/together.py)" -ge 1 ] || true
[ "$ms" -lt 1900 ] || fail "learn/together.py took ${ms}ms. Three one-second waits run together take about 1s."
[ "$ms" -ge 900 ] || fail "learn/together.py took ${ms}ms: does it wait a second at all?"
echo "✓ Three waits overlapped: ${ms}ms."
