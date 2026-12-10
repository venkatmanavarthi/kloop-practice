set -e
cd "$LAB_DIR"
cat > shop/prices.py <<'PY'
"""Prices per item, from data/prices.json."""
import json
from decimal import Decimal


def load_prices():
    with open("data/prices.json") as f:
        return json.load(f, parse_float=Decimal)
PY
