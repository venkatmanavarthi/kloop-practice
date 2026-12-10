set -e
cd "$LAB_DIR"
cat > internal/stats/stats.go <<'EOF'
package stats

// Counter counts hits per product. The HTTP handlers call Hit concurrently.
type Counter struct {
	hits map[string]int
}

func New() *Counter { return &Counter{hits: map[string]int{}} }

// Hit records one view of a product.
func (c *Counter) Hit(name string) { c.hits[name]++ }

// Get returns how many times a product was viewed.
func (c *Counter) Get(name string) int { return c.hits[name] }
EOF
