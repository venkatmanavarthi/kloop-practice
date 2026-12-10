# One slow call freezes everything

The supplier's SDK is synchronous. Since `price()` started using it, the whole service freezes for half a second at a time, and 8 prices take 4 seconds, even though they're requested together.

asyncio runs everything on **one thread**. Concurrency only happens at `await`: that's where a coroutine gives the thread back to the event loop. A **blocking** call (`time.sleep`, `requests.get`, a sync SDK, heavy CPU) holds the thread, so nothing else runs until it returns. `asyncio.to_thread(f, *args)` runs a blocking function in a worker thread and lets you `await` it.

## Your task

1. `python try.py`. How long do 8 prices take?
2. Make `price()` stop blocking the event loop. You can't change `legacy_sdk.py`.

`prices_for` still awaits one price at a time: that's the next step.
