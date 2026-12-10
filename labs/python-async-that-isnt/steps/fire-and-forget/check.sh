cd "$LAB_DIR"
cat > /tmp/check.py <<'EOF'
import asyncio, os, sys, time
sys.path.insert(0, os.environ["LAB_DIR"])
from shop.orders import place_orders

async def main():
    db = []
    orders = [{"id": i} for i in range(20)]
    start = time.monotonic()
    await place_orders(orders, db)
    took = time.monotonic() - start
    if len(db) != 20:
        print(f"✗ When place_orders returned, {len(db)} of 20 orders were in the database."); sys.exit(1)
    if took > 0.5:
        print(f"✗ 20 orders took {took:.1f}s to save: save them concurrently."); sys.exit(1)

asyncio.run(main())
EOF
out=$(timeout 20 python /tmp/check.py 2>&1); rc=$?
if [ $rc = 124 ]; then echo "✗ It never finished: still running after 20s."; exit 1; fi
if [ $rc != 0 ]; then echo "$out" | grep '^✗' | head -n 1 | grep . || { echo "✗ The check crashed:"; echo "$out" | tail -n 4; }; exit 1; fi
echo "✓ place_orders saves every order concurrently, and waits for them."
