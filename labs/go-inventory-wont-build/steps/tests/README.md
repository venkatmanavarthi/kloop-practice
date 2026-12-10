# Write a test

Tests live in files ending `_test.go`, in the same package. A test is a function `TestXxx(t *testing.T)`; `t.Errorf` reports a failure, `t.Fatalf` also stops the test. **Table tests** run one check over many cases.

    package main

    import "testing"

    func TestSum(t *testing.T) {
        cases := []struct{ n, want int }{{1, 1}, {4, 10}, {10, 55}}
        for _, c := range cases {
            if got := sumTo(c.n); got != c.want {
                t.Errorf("sumTo(%d) = %d, want %d", c.n, got, c.want)
            }
        }
    }

    go test ./...            # every package
    go test -v -run TestSum  # one test, with names
    go test -count=3 ./...   # run three times, skipping the cache

## Your task

In `hello/`, write a function and a test for it, and make `go test ./...` pass.
