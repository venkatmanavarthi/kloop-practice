# How a client times out

Go's `http.DefaultClient` has **no timeout**: a server that accepts a connection and never answers keeps the caller waiting forever. `http.Client{Timeout: d}` bounds the whole request; `http.Server` has its own `ReadHeaderTimeout`, `ReadTimeout`, `WriteTimeout` and `IdleTimeout` for the other side.

`learn/slowclient` starts a server that never answers, then calls it with a 1-second client timeout.

    go run ./learn/slowclient

## Your task

Run it, and write the error it prints into `notes/client-timeout.txt`.
