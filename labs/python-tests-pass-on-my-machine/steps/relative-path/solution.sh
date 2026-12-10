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
