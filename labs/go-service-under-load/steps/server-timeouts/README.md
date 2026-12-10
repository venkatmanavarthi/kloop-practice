# A thousand idle connections

The gateway stops accepting requests a few times a day. Each time, it holds thousands of open connections that have sent nothing, or half a request header, and are just waiting.

A Go `http.Server` with no timeouts waits **forever** for a client to send its request. That makes it easy to exhaust (accidentally, or with a "slowloris" attack): open many connections, send nothing. `ReadHeaderTimeout` limits how long a client may take to send its headers; `ReadTimeout`, `WriteTimeout` and `IdleTimeout` bound the rest of the connection's life.

## Your task

1. Read `NewServer` in `server.go`.
2. Make the server drop a connection that hasn't sent its headers within a few seconds. Leave enough time for `/report`, which takes a second to answer.
