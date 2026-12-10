# gateway

An HTTP gateway in front of a pricing service.

    go run .                                  # listens on :8080
    curl localhost:8080/healthz
    curl localhost:8080/report                # takes about a second
    go test ./...

Each step's Check runs its own tests (and, for shutdown, the real binary) against your code.
