# Goroutines that never end

After a day in production the pricer uses gigabytes of memory, and a goroutine dump shows hundreds of thousands of goroutines, all stuck in `search.First`.

A goroutine that blocks forever is a **leak**: it and everything it references stay in memory. A classic cause is sending on an unbuffered channel that nobody will ever receive from again. `First` returns after the first answer. What happens to the backends that answer later?

## Your task

1. Read `internal/search/search.go`, and follow what each goroutine does after `First` returns.
2. Fix `First` so no goroutine outlives it by more than its backend call, without changing what it returns.

`runtime.NumGoroutine()` counts the goroutines alive. The check calls `First` 200 times and compares.
