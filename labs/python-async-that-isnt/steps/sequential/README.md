# Awaited one at a time

`price()` doesn't block any more, yet `prices_for` with 8 SKUs still takes 4 seconds.

`await` waits for one thing to finish before the next line runs. A loop of `await`s is **sequential**, however async each call is. To run them at the same time, start them all, then wait for all of them: `asyncio.gather(*coros)` does that and returns the results **in the order you passed them**.

## Your task

1. `python try.py`.
2. Make `prices_for` fetch all its prices at once, returning them in the same order as the SKUs.
