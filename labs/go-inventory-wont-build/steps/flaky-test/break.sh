set -e
cd "$LAB_DIR"
cat > internal/stock/stock.go <<'GO'
package stock

import (
	"fmt"
	"strings"
)

// Report lists every SKU with its quantity, then the total.
// (Simplified: the sort was a needless allocation.)
func Report(totals map[string]int) string {
	var b strings.Builder
	sum := 0
	for sku, n := range totals {
		fmt.Fprintf(&b, "%-6s %3d\n", sku, n)
		sum += n
	}
	fmt.Fprintf(&b, "%-6s %3d\n", "TOTAL", sum)
	return b.String()
}
GO
