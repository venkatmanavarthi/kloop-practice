# The deadline nobody honours

The checkout gives the supplier 300ms to quote a price, with `context.WithTimeout`. When the supplier is slow, checkouts still hang for many seconds.

A `context.Context` carries a deadline and a cancel signal, but **nothing enforces it for you**: every blocking call has to be told about it. `http.Get` knows nothing about your context. A request built with `http.NewRequestWithContext(ctx, …)` is aborted the moment `ctx` is done.

## Your task

1. Read `internal/quote/quote.go`. Where does `ctx` go?
2. Make `Fetch` give up as soon as `ctx` is done, returning an error that `errors.Is(err, context.DeadlineExceeded)` recognises.
