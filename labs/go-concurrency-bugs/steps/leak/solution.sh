set -e
cd "$LAB_DIR"
cat > internal/search/search.go <<'EOF'
package search

import "context"

// Backend answers a query, or fails.
type Backend func(ctx context.Context, q string) (string, error)

// First asks every backend at once and returns the first answer.
func First(ctx context.Context, q string, backends ...Backend) (string, error) {
	// Room for every answer, so the slower backends never block once we've stopped listening.
	results := make(chan string, len(backends))
	for _, b := range backends {
		go func() {
			r, err := b(ctx, q)
			if err == nil {
				results <- r
			}
		}()
	}
	select {
	case r := <-results:
		return r, nil
	case <-ctx.Done():
		return "", ctx.Err()
	}
}
EOF
