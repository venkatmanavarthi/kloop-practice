# The test that fails on Tuesdays

A teammate tidied up `stock.Report` and says the tests passed on their machine. In CI the test fails most of the time, but not always, and the report comes out in a different order on each run.

In Go, **ranging over a map gives its keys in an unspecified order**, and the runtime deliberately varies it from one run to the next. Code that relies on map order works by accident, sometimes.

## Your task

1. Run `go test ./...` a few times, then `go test -count=20 ./internal/stock/`. Run `go run .` twice and compare the output.
2. Find where the order comes from in `internal/stock/stock.go`.
3. Make the report list SKUs alphabetically every time, with `TOTAL` last. Fix the code, not the test.
