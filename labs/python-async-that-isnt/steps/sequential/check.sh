cd "$LAB_DIR"
cat > /tmp/check.py <<'EOF'
import asyncio, os, sys, time
sys.path.insert(0, os.environ["LAB_DIR"])
from shop.prices import prices_for

async def main():
    skus = [f"sku-{'x' * i}" for i in range(8)]
    start = time.monotonic()
    got = await prices_for(skus)
    took = time.monotonic() - start
    if got != [100 + len(s) for s in skus]:
        print(f"✗ prices_for returned {got}: wrong prices, or in the wrong order."); sys.exit(1)
    if took > 1.6:
        print(f"✗ prices_for with 8 SKUs took {took:.1f}s."); sys.exit(1)

asyncio.run(main())
EOF
out=$(timeout 20 python /tmp/check.py 2>&1); rc=$?
if [ $rc = 124 ]; then echo "✗ It never finished: still running after 20s."; exit 1; fi
if [ $rc != 0 ]; then echo "$out" | grep '^✗' | head -n 1 | grep . || { echo "✗ The check crashed:"; echo "$out" | tail -n 4; }; exit 1; fi
echo "✓ prices_for fetches all its prices at once, in order."
