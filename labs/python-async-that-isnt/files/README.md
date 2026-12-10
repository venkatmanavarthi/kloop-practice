# Async that isn't

An asyncio service: `shop/prices.py`, `shop/orders.py`, `shop/supplier.py`.
`shop/legacy_sdk.py` is the supplier's own SDK: you can't change it.

    python try.py                         # time a batch of prices
    python -X dev try.py                  # asyncio debug mode: warns about slow callbacks

Each step's Check runs its own test against your code.
