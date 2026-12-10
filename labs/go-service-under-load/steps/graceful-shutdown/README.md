# Every deploy drops requests

On each deploy, users get errors for a moment. The orchestrator sends the old gateway `SIGTERM` and waits up to 30 seconds for it to exit, but the gateway dies instantly, cutting off every request in flight.

A process that doesn't handle `SIGTERM` is killed immediately. `http.Server.Shutdown` stops accepting new connections, **waits for requests in flight to finish**, then returns. `signal.NotifyContext` gives you a context that's cancelled when a signal arrives.

## Your task

1. `go build -o gateway . && ./gateway &`, then `curl localhost:8080/report & sleep 0.3; kill %1`. What does curl get? (Build and run the binary: `go run` doesn't pass `SIGTERM` on to the program.)
2. Change `main.go` to shut down gracefully on `SIGTERM`: finish requests in flight, then exit.
