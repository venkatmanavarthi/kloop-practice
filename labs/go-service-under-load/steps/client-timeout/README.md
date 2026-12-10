# Hung on the pricing service

The pricing service had a bad deploy: it accepted connections and never answered. The gateway didn't fail fast. Every request to it hung, until the gateway ran out of memory.

Go's `http.Client` has **no timeout by default**: a request can wait forever for a server that never answers. `http.Client.Timeout` bounds the whole exchange (connecting, sending, waiting, reading the body). Every client that talks over a network needs one.

## Your task

1. Find the client `FetchPrice` uses.
2. Make `FetchPrice` fail within a couple of seconds when the pricing service doesn't answer.
