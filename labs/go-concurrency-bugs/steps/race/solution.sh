set -e
cd "$LAB_DIR"
cat > internal/stats/stats.go <<'EOF'
package stats

import "sync"

// Counter counts hits per product. The HTTP handlers call Hit concurrently.
type Counter struct {
	mu   sync.Mutex
	hits map[string]int
}

func New() *Counter { return &Counter{hits: map[string]int{}} }

// Hit records one view of a product.
func (c *Counter) Hit(name string) {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.hits[name]++
}

// Get returns how many times a product was viewed.
func (c *Counter) Get(name string) int {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.hits[name]
}
EOF
