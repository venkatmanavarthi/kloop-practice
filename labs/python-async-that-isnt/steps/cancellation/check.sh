cd "$LAB_DIR"
cat > /tmp/check.py <<'EOF'
import asyncio, os, sys, time
sys.path.insert(0, os.environ["LAB_DIR"])
from shop.supplier import fetch_with_retry

async def main():
    if await asyncio.wait_for(fetch_with_retry("apple"), timeout=1) != 7:
        print("✗ fetch_with_retry('apple') didn't return the stock level."); sys.exit(1)
    start = time.monotonic()
    try:
        await asyncio.wait_for(fetch_with_retry("discontinued-1"), timeout=0.5)
    except TimeoutError:
        pass
    else:
        print("✗ fetch_with_retry returned for a SKU the supplier can't serve."); sys.exit(1)
    if (took := time.monotonic() - start) > 1.5:
        print(f"✗ The 0.5s timeout took {took:.1f}s to fire."); sys.exit(1)

asyncio.run(main())
EOF
out=$(timeout 8 python /tmp/check.py 2>&1); rc=$?
if [ $rc = 124 ]; then echo "✗ It never finished: still running after 8s."; exit 1; fi
if [ $rc != 0 ]; then echo "$out" | grep '^✗' | head -n 1 | grep . || { echo "✗ The check crashed:"; echo "$out" | tail -n 4; }; exit 1; fi
echo "✓ Retries continue on errors, and timeouts cancel them."
