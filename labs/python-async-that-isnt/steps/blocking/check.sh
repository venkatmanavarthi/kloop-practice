cd "$LAB_DIR"
cat > /tmp/check.py <<'EOF'
import asyncio, os, sys, time
sys.path.insert(0, os.environ["LAB_DIR"])
import importlib.util, inspect
from shop import legacy_sdk
src = inspect.getsource(legacy_sdk)
if "time.sleep(0.5)" not in src:
    print("✗ legacy_sdk.py was changed. It's the supplier's code: change price() instead."); sys.exit(1)
from shop.prices import price

async def main():
    lag = 0.0
    async def heartbeat():
        nonlocal lag
        while True:
            t = time.monotonic()
            await asyncio.sleep(0.02)
            lag = max(lag, time.monotonic() - t - 0.02)
    beat = asyncio.create_task(heartbeat())
    await asyncio.sleep(0.05)
    start = time.monotonic()
    got = await asyncio.gather(*(price(f"sku-{i}") for i in range(8)))
    took = time.monotonic() - start
    beat.cancel()
    if got != [100 + len(f"sku-{i}") for i in range(8)]:
        print(f"✗ price() returned {got}"); sys.exit(1)
    if lag > 0.2:
        print(f"✗ While prices were fetched, the event loop was frozen for up to {lag:.1f}s at a time."); sys.exit(1)
    if took > 1.6:
        print(f"✗ 8 prices requested together took {took:.1f}s."); sys.exit(1)

asyncio.run(main())
EOF
out=$(timeout 20 python /tmp/check.py 2>&1); rc=$?
if [ $rc = 124 ]; then echo "✗ It never finished: still running after 20s."; exit 1; fi
if [ $rc != 0 ]; then echo "$out" | grep '^✗' | head -n 1 | grep . || { echo "✗ The check crashed:"; echo "$out" | tail -n 4; }; exit 1; fi
echo "✓ price() no longer blocks the event loop: 8 prices together take about a second."
