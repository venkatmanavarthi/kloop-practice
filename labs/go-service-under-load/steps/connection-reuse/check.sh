cd "$LAB_DIR"
f=zz_check_test.go
trap 'rm -f "$f"' EXIT
cat > "$f" <<'EOF'
package main

import (
	"fmt"
	"net"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync/atomic"
	"testing"
)

func TestCheckReusesConnections(t *testing.T) {
	var conns int64
	s := httptest.NewUnstartedServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintln(w, "199")
		fmt.Fprint(w, strings.Repeat("metadata ", 8000))
	}))
	s.Config.ConnState = func(c net.Conn, st http.ConnState) {
		if st == http.StateNew {
			atomic.AddInt64(&conns, 1)
		}
	}
	s.Start()
	defer s.Close()
	UpstreamURL = s.URL
	for i := 0; i < 50; i++ {
		p, err := FetchPrice("apple")
		if err != nil || p != "199" {
			t.Fatalf("FetchPrice = %q, %v; want 199", p, err)
		}
	}
	if n := atomic.LoadInt64(&conns); n > 2 {
		t.Fatalf("50 sequential calls opened %d connections", n)
	}
}
EOF
if ! out=$(timeout 120 go test -count=1 -run 'TestCheck' . 2>&1); then
  echo "✗ The check's tests fail:"; echo "$out" | grep -E -- '--- FAIL|_test.go|panic|cannot|undefined' | head -n 10; exit 1
fi
echo "✓ 50 price lookups share one connection."
