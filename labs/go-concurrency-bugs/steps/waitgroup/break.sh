set -e
cd "$LAB_DIR"
cat > internal/batch/batch.go <<'EOF'
package batch

import "sync"

// PriceAll prices every SKU concurrently and returns all the prices.
func PriceAll(skus []string, price func(string) int) map[string]int {
	var wg sync.WaitGroup
	var mu sync.Mutex
	out := make(map[string]int, len(skus))
	for _, s := range skus {
		go func() {
			wg.Add(1)
			defer wg.Done()
			p := price(s)
			mu.Lock()
			out[s] = p
			mu.Unlock()
		}()
	}
	wg.Wait()
	return out
}
EOF
