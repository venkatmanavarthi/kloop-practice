cd "$LAB_DIR"
f=zz_check_test.go
trap 'rm -f "$f"' EXIT
cat > "$f" <<'EOF'
package main

import (
	"fmt"
	"net/http"
	"net/http/httptest"
	"testing"
	"time"
)

func TestCheckGivesUpOnHungUpstream(t *testing.T) {
	release := make(chan struct{})
	s := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		select {
		case <-release:
		case <-r.Context().Done():
		}
		fmt.Fprintln(w, "199")
	}))
	defer s.Close()
	defer close(release)
	UpstreamURL = s.URL
	done := make(chan error, 1)
	go func() {
		_, err := FetchPrice("apple")
		done <- err
	}()
	select {
	case err := <-done:
		if err == nil {
			t.Fatal("FetchPrice returned no error when the pricing service never answered")
		}
	case <-time.After(4 * time.Second):
		t.Fatal("FetchPrice was still waiting after 4s for a pricing service that never answers")
	}
}
EOF
if ! out=$(timeout 120 go test -count=1 -timeout=10s -run 'TestCheck' . 2>&1); then
  echo "✗ The check's tests fail:"; echo "$out" | grep -E -- '--- FAIL|_test.go|panic|cannot|undefined' | head -n 10; exit 1
fi
echo "✓ FetchPrice gives up on a pricing service that doesn't answer."
