# Goroutines and channels

`go f()` runs `f` in a new **goroutine**, concurrently. Goroutines talk over **channels**: `ch <- v` sends, `v := <-ch` receives. On an unbuffered channel, a send waits until someone receives, so the two meet. A program where every goroutine is waiting on a channel nobody will touch dies with `all goroutines are asleep - deadlock!`.

    results := make(chan int)
    go func() {
        sum := 0
        for i := 1; i <= 10; i++ { sum += i }
        results <- sum           // waits for main to receive
    }()
    fmt.Println("sum", <-results)

`for v := range ch` receives until the sender calls `close(ch)`.

## Your task

In `hello/`, make the program also print `sum 55`, computed in a goroutine and sent over a channel.
