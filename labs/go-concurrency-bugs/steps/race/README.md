# Concurrent map writes

Under load the pricer sometimes dies with `fatal error: concurrent map writes`, and the view counts it reports are too low.

Go maps aren't safe for concurrent use: two goroutines writing at once corrupt them, and the runtime crashes on purpose when it notices. Even a plain `n++` on shared memory is a **data race**: read, add, write can interleave and lose updates. The **race detector** (`go test -race`) instruments memory access and reports races as they happen, with both stack traces.

## Your task

1. `go test -race ./internal/stats/`, and read the report.
2. Make `Counter` safe to use from many goroutines at once (`internal/stats/stats.go`).
