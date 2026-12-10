package stats

import (
	"sync"
	"testing"
)

func TestConcurrentHits(t *testing.T) {
	c := New()
	var wg sync.WaitGroup
	for g := 0; g < 50; g++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for i := 0; i < 1000; i++ {
				c.Hit("apple")
				_ = c.Get("apple")
			}
		}()
	}
	wg.Wait()
	if got := c.Get("apple"); got != 50000 {
		t.Fatalf("50 goroutines x 1000 hits counted %d, want 50000", got)
	}
}
