cd "$LAB_DIR"
f=internal/quote/zz_check_test.go
trap 'rm -f "$f"' EXIT
cat > "$f" <<'EOF'
package quote

import (
	"context"
	"errors"
	"fmt"
	"net/http"
	"net/http/httptest"
	"testing"
	"time"
)

func supplier(delay time.Duration) *httptest.Server {
	return httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		select {
		case <-time.After(delay):
			fmt.Fprintln(w, "250")
		case <-r.Context().Done():
		}
	}))
}

func TestCheckFastSupplier(t *testing.T) {
	s := supplier(0)
	defer s.Close()
	SupplierURL = s.URL
	if p, err := Fetch(context.Background(), "apple"); err != nil || p != 250 {
		t.Fatalf("Fetch = %d, %v; want 250", p, err)
	}
}

func TestCheckHonoursDeadline(t *testing.T) {
	s := supplier(3 * time.Second)
	defer s.Close()
	SupplierURL = s.URL
	ctx, cancel := context.WithTimeout(context.Background(), 300*time.Millisecond)
	defer cancel()
	start := time.Now()
	_, err := Fetch(ctx, "apple")
	if took := time.Since(start); took > time.Second {
		t.Fatalf("Fetch with a 300ms deadline took %v", took.Round(time.Millisecond))
	}
	if !errors.Is(err, context.DeadlineExceeded) {
		t.Fatalf("Fetch returned %v; want an error that errors.Is(err, context.DeadlineExceeded)", err)
	}
}
EOF
if ! out=$(timeout 120 go test -count=1 -run 'TestCheck' ./internal/quote/ 2>&1); then
  echo "✗ The check's tests fail:"; echo "$out" | grep -E -- '--- FAIL|_test.go|panic' | head -n 10; exit 1
fi
echo "✓ Fetch gives up when its context is done."
