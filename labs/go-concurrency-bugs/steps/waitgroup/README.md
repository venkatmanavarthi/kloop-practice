# Some prices go missing

`PriceAll` prices a basket concurrently. Most of the time a few prices are missing from the result, a different few each time. Occasionally the race detector complains too.

A `sync.WaitGroup` waits until its counter is back to zero. `Wait` doesn't know about goroutines that haven't called `Add` yet: if the counter is zero when `Wait` runs, it returns at once. So `Add` must happen **before** the `go` statement, in the goroutine that will `Wait`.

## Your task

1. `go test -count=20 -race ./internal/batch/`.
2. Fix `internal/batch/batch.go` so `PriceAll` always returns every price.
