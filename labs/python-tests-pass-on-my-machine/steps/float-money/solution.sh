cd "$LAB_DIR"
cat > shop/prices.py <<'PY'
"""Prices per item, from data/prices.json."""
import json
from decimal import Decimal
from pathlib import Path

# Next to the package, wherever the code is run from.
PRICES_FILE = Path(__file__).resolve().parent.parent / "data" / "prices.json"


def load_prices():
    with open(PRICES_FILE) as f:
        return json.load(f, parse_float=Decimal)
PY
cat > shop/cart.py <<'PY'
"""A shopping cart: a list of (sku, qty) pairs."""
from decimal import Decimal

from .prices import load_prices


def add_item(sku, qty=1, cart=None):
    """Adds qty of sku to cart and returns the cart. Starts a new cart if none is given."""
    if cart is None:
        cart = []
    cart.append((sku, qty))
    return cart


def total(cart):
    prices = load_prices()
    return sum((prices[sku] * qty for sku, qty in cart), Decimal("0.00"))
PY
