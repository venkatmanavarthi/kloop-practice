set -e
cd "$LAB_DIR"
cat > internal/quote/quote.go <<'EOF'
package quote

import (
	"context"
	"fmt"
	"io"
	"net/http"
	"strconv"
	"strings"
)

// SupplierURL is the supplier's pricing API. It can be very slow.
var SupplierURL = "http://supplier.internal"

// Fetch gets the price of sku, in cents, from the supplier.
// It must give up when ctx is done: callers set deadlines.
func Fetch(ctx context.Context, sku string) (int, error) {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, SupplierURL+"/price/"+sku, nil)
	if err != nil {
		return 0, err
	}
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		return 0, err
	}
	defer resp.Body.Close()
	b, err := io.ReadAll(resp.Body)
	if err != nil {
		return 0, err
	}
	if resp.StatusCode != http.StatusOK {
		return 0, fmt.Errorf("supplier: %s", resp.Status)
	}
	return strconv.Atoi(strings.TrimSpace(string(b)))
}
EOF
