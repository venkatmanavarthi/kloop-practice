# pricer

Four small packages that run concurrently, each with its own bug.

    go test ./...                 # the tests
    go test -race ./...           # with the race detector
    go test -count=20 ./...       # run each test 20 times: flaky bugs show up
    go test -run TestName -v ./internal/search/

Each step's Check runs its own tests against your code.
