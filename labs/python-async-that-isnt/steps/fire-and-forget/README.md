# Orders that weren't saved

Customers get a confirmation, but some orders never reach the database. `place_orders` returns straight away, and right after it returns, the database is missing orders.

`asyncio.create_task` **schedules** a coroutine and returns at once; the task runs later, when the loop gets to it. If nobody awaits it, nothing waits for it to finish, errors in it are lost, and if the program (or the request) ends first, it never completes. The event loop also keeps only a weak reference to tasks, so one with no other reference can disappear mid-flight. `asyncio.TaskGroup` (or `gather`) runs tasks concurrently **and** waits for all of them.

## Your task

1. Read `place_orders` in `shop/orders.py`.
2. Make it save every order concurrently, and return only when they're all saved.
