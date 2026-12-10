# Contexts and deadlines

A `context.Context` carries a **deadline** and a **cancel signal** through a chain of calls. Long work should watch `ctx.Done()` and give up when it closes; `ctx.Err()` then says why: `context.Canceled` or `context.DeadlineExceeded`.

    ctx, cancel := context.WithTimeout(context.Background(), 200*time.Millisecond)
    defer cancel()                       // always: it frees the timer
    select {
    case <-time.After(time.Second):      // the slow work
    case <-ctx.Done():
        fmt.Println(ctx.Err())
    }

`learn/ctxdemo` does exactly that.

## Your task

Run `go run ./learn/ctxdemo`, and write what it prints into `notes/ctx-err.txt`.
