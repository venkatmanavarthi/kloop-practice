# One thread, many waits

`asyncio` runs many coroutines on **one thread**. A coroutine runs until it reaches an `await` on something that waits (a network call, `asyncio.sleep`), and the event loop runs another one meanwhile. So waits overlap, but only if they're started together: `await a(); await b()` still runs one after the other.

    import asyncio, time

    async def fetch(name):
        await asyncio.sleep(1)          # stands in for a network call
        return name

    async def main():
        start = time.monotonic()
        print(await asyncio.gather(fetch("a"), fetch("b"), fetch("c")))
        print(f"took {time.monotonic() - start:.1f}s")    # ~1s, not 3s

    asyncio.run(main())

## Your task

Write `learn/together.py` that runs three one-second waits **at the same time**, finishing in about one second.
