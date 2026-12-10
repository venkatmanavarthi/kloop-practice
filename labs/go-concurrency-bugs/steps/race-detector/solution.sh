set -e
cd "$LAB_DIR"
cat > learn/counter/counter.go <<'EOF'
// Package counter counts page views from many goroutines.
package counter

import (
	"sync"
	"sync/atomic"
)

// Count starts n goroutines that each record one view, and returns the total.
func Count(n int) int {
	var views atomic.Int64
	var wg sync.WaitGroup
	for i := 0; i < n; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			views.Add(1)
		}()
	}
	wg.Wait()
	return int(views.Load())
}
EOF
