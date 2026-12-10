set -e
cd "$LAB_DIR"
cat > shop/prices.py <<'EOF'
"""Prices, from the supplier."""
import asyncio

from . import legacy_sdk


async def price(sku: str) -> int:
    """The price of one SKU, in cents."""
    return await asyncio.to_thread(legacy_sdk.get_price, sku)


async def prices_for(skus: list[str]) -> list[int]:
    """The prices of several SKUs, in the same order."""
    out = []
    for s in skus:
        out.append(await price(s))
    return out
EOF
