cd "$LAB_DIR"
f=internal/stats/zz_check_test.go
trap 'rm -f "$f"' EXIT
cat > "$f" <<'EOF'
package stats

import (
	"sync"
	"testing"
)

func TestCheckConcurrentHits(t *testing.T) {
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
EOF
if ! out=$(timeout 120 go test -race -count=3 -run 'TestCheck' ./internal/stats/ 2>&1); then
  echo "✗ 50 goroutines hitting the counter at once (go test -race):"; echo "$out" | grep -v '^\s*$' | head -n 20; exit 1
fi
echo "✓ The counter counts every hit, with no data race."
