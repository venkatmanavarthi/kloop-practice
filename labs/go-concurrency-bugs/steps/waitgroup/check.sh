cd "$LAB_DIR"
f=internal/batch/zz_check_test.go
trap 'rm -f "$f"' EXIT
cat > "$f" <<'EOF'
package batch

import (
	"fmt"
	"testing"
	"time"
)

func TestCheckEveryPrice(t *testing.T) {
	skus := make([]string, 200)
	for i := range skus {
		skus[i] = fmt.Sprintf("sku-%d", i)
	}
	got := PriceAll(skus, func(s string) int { time.Sleep(time.Millisecond); return len(s) })
	if len(got) != len(skus) {
		t.Fatalf("PriceAll returned %d prices for %d SKUs", len(got), len(skus))
	}
}
EOF
if ! out=$(timeout 120 go test -race -count=20 -run 'TestCheck' ./internal/batch/ 2>&1); then
  echo "✗ Run 20 times with the race detector:"; echo "$out" | grep -E -- 'returned|DATA RACE|--- FAIL' | sort | uniq -c | head -n 6; exit 1
fi
echo "✓ PriceAll returns every price, 20 runs out of 20, with no race."
