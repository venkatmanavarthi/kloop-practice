# A new connection for every call

The pricing team says the gateway opens a new TCP connection for every single price lookup, tens of thousands a minute, and their load balancer is running out of ports.

Go's HTTP client keeps connections open and **reuses** them, but only if you give the connection back: the response body must be **read to the end and closed**. A body that's never closed keeps its connection busy forever (a leak); one that's closed half-read makes the client throw the connection away.

## Your task

1. Read `FetchPrice` in `upstream.go`. What happens to `resp.Body`?
2. Make sequential calls reuse one connection. The pricing service's answer has more after the first line.
