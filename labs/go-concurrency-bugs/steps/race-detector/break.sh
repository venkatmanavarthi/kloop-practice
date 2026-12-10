set -e
cd "$LAB_DIR"
mkdir -p learn/counter
cat > learn/counter/counter.go <<'EOF'
// Package counter counts page views from many goroutines.
package counter

import "sync"

// Count starts n goroutines that each record one view, and returns the total.
func Count(n int) int {
	views := 0
	var wg sync.WaitGroup
	for i := 0; i < n; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			views++
		}()
	}
	wg.Wait()
	return views
}
EOF
cat > learn/counter/counter_test.go <<'EOF'
package counter

import "testing"

func TestCount(t *testing.T) {
	if got := Count(2000); got != 2000 {
		t.Fatalf("Count(2000) = %d, want 2000", got)
	}
}
EOF
