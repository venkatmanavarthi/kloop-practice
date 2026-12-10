# The timeout that never fires

Stock checks are bounded: `await asyncio.wait_for(fetch_with_retry(sku), timeout=0.5)`. For discontinued products the supplier is down, and those requests hang forever instead of timing out after half a second.

A timeout in asyncio works by **cancelling** the task: `CancelledError` is raised inside it, at the `await` it's waiting on. If the code catches that exception and carries on, the cancellation is lost, and the timeout waits forever. That's why `CancelledError` is a `BaseException`, not an `Exception`: `except Exception` lets it through, `except BaseException` (or a bare `except:`) swallows it.

## Your task

1. Read `fetch_with_retry` in `shop/supplier.py`.
2. Keep retrying on errors, but let cancellation through, so the timeout works.
