"""Try things out: python try.py"""
import asyncio
import time

from shop.prices import prices_for


async def main():
    start = time.monotonic()
    print(await prices_for([f"sku-{i}" for i in range(8)]))
    print(f"took {time.monotonic() - start:.1f}s")


asyncio.run(main())
