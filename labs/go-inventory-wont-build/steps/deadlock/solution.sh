cd "$LAB_DIR"
cat > internal/orders/orders.go <<'GO'
package orders

import "sync"

// Line is one SKU and how many of it were ordered.
type Line struct {
	SKU string
	Qty int
}

// Totals adds up each batch in its own goroutine, then merges the results.
func Totals(batches [][]Line) map[string]int {
	results := make(chan map[string]int)
	var wg sync.WaitGroup
	for _, batch := range batches {
		wg.Add(1)
		go func(batch []Line) {
			defer wg.Done()
			sum := map[string]int{}
			for _, l := range batch {
				sum[l.SKU] += l.Qty
			}
			results <- sum
		}(batch)
	}

	// Close results once every worker has sent, so the range below ends.
	go func() {
		wg.Wait()
		close(results)
	}()

	total := map[string]int{}
	for sum := range results {
		for sku, n := range sum {
			total[sku] += n
		}
	}
	return total
}
GO
