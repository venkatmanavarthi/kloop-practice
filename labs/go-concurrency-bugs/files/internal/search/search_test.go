package search

import (
	"context"
	"errors"
	"runtime"
	"testing"
	"time"
)

func answerAfter(s string, d time.Duration) Backend {
	return func(ctx context.Context, q string) (string, error) {
		select {
		case <-time.After(d):
			return s, nil
		case <-ctx.Done():
			return "", ctx.Err()
		}
	}
}

func TestFirstAnswerWins(t *testing.T) {
	r, err := First(context.Background(), "apple", answerAfter("slow", 30*time.Millisecond), answerAfter("fast", time.Millisecond))
	if err != nil || r != "fast" {
		t.Fatalf("First = %q, %v; want the fastest answer, \"fast\"", r, err)
	}
}

func TestFailingBackendsTimeOut(t *testing.T) {
	fail := func(ctx context.Context, q string) (string, error) { return "", errors.New("down") }
	ctx, cancel := context.WithTimeout(context.Background(), 50*time.Millisecond)
	defer cancel()
	if _, err := First(ctx, "apple", fail, fail); err == nil {
		t.Fatal("First returned no error when every backend failed")
	}
}

func TestNoLeakedGoroutines(t *testing.T) {
	before := runtime.NumGoroutine()
	for i := 0; i < 200; i++ {
		First(context.Background(), "apple", answerAfter("a", time.Millisecond), answerAfter("b", 5*time.Millisecond), answerAfter("c", 10*time.Millisecond))
	}
	time.Sleep(100 * time.Millisecond)
	if leaked := runtime.NumGoroutine() - before; leaked > 5 {
		t.Fatalf("200 calls to First left %d goroutines behind", leaked)
	}
}
