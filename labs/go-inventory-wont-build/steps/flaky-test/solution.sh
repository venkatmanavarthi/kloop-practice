cd "$LAB_DIR"
cat > internal/stock/stock.go <<'GO'
package stock

import (
	"fmt"
	"sort"
	"strings"
)

// Report lists every SKU with its quantity, alphabetically, then the total.
func Report(totals map[string]int) string {
	skus := make([]string, 0, len(totals))
	for sku := range totals {
		skus = append(skus, sku)
	}
	sort.Strings(skus)

	var b strings.Builder
	sum := 0
	for _, sku := range skus {
		fmt.Fprintf(&b, "%-6s %3d\n", sku, totals[sku])
		sum += totals[sku]
	}
	fmt.Fprintf(&b, "%-6s %3d\n", "TOTAL", sum)
	return b.String()
}
GO
