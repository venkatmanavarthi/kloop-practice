"""The supplier's official SDK. It's synchronous, and we can't change it."""
import time


def get_price(sku: str) -> int:
    """Asks the supplier for a price, in cents. Takes about half a second."""
    time.sleep(0.5)
    return 100 + len(sku)
