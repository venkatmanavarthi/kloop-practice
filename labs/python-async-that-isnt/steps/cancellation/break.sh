set -e
cd "$LAB_DIR"
cat > shop/supplier.py <<'EOF'
"""Talking to the supplier's flaky stock API."""
import asyncio


async def fetch_stock(sku: str) -> int:
    """Stock level for sku (simulated). The supplier is down for "discontinued" SKUs."""
    await asyncio.sleep(0.05)
    if sku.startswith("discontinued"):
        raise ConnectionError("supplier unavailable")
    return 7


async def fetch_with_retry(sku: str) -> int:
    """fetch_stock, retried until it works. Callers bound it with timeouts."""
    while True:
        try:
            return await fetch_stock(sku)
        except BaseException:  # anything goes wrong: retry
            await asyncio.sleep(0.1)
EOF
