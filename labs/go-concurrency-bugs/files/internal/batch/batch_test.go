package batch

import (
	"fmt"
	"testing"
	"time"
)

func TestEveryPrice(t *testing.T) {
	skus := make([]string, 200)
	for i := range skus {
		skus[i] = fmt.Sprintf("sku-%d", i)
	}
	got := PriceAll(skus, func(s string) int { time.Sleep(time.Millisecond); return len(s) })
	if len(got) != len(skus) {
		t.Fatalf("PriceAll returned %d prices for %d SKUs", len(got), len(skus))
	}
}
