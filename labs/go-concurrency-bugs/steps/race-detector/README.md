# The race detector

A **data race** is two goroutines touching the same variable at once, with at least one writing. The result is undefined: lost updates, torn values, crashes that come and go. `-race` builds the program with checks that catch races as they happen and print both stacks.

`learn/counter` counts with many goroutines and loses counts:

    go test ./learn/counter              # sometimes passes, sometimes not
    go test -race ./learn/counter        # WARNING: DATA RACE, with the two lines involved

Fixes: guard the variable with a `sync.Mutex` (`mu.Lock()`, `defer mu.Unlock()`), or use `sync/atomic` (`atomic.Int64` and its `Add`).

## Your task

Make `go test -race -count=3 ./learn/counter` pass.
