# All goroutines are asleep

To speed up the report, someone made `orders.Totals` add up each batch in its own goroutine. It builds, but now the program dies at once:

    fatal error: all goroutines are asleep - deadlock!

Go detects when **every** goroutine is blocked, waiting on something that can never happen, and stops the program rather than hang forever.

A send on an **unbuffered channel** blocks until another goroutine receives it. `sync.WaitGroup.Wait` blocks until every `Done` has been called.

## Your task

1. Run `go run .` and read the stack trace. It lists each goroutine and the line where it's stuck.
2. Work out what each goroutine is waiting for, and why that never arrives.
3. Fix `internal/orders/orders.go` so the report prints again. Keep the goroutines: the point was to add the batches up concurrently.
