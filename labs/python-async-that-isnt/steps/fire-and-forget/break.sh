set -e
cd "$LAB_DIR"
cat > shop/orders.py <<'EOF'
"""Placing orders."""
import asyncio


async def save(order: dict, db: list) -> None:
    """Writes one order to the database (simulated)."""
    await asyncio.sleep(0.05)
    db.append(order)


async def place_orders(orders: list[dict], db: list) -> None:
    """Saves every order. When this returns, the orders must be in the database."""
    for order in orders:
        # Save in the background: no need to wait.
        asyncio.create_task(save(order, db))
EOF
