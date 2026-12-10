cd "$LAB_DIR"
f=zz_check_test.go
trap 'rm -f "$f"' EXIT
cat > "$f" <<'EOF'
package main

import (
	"io"
	"net"
	"net/http"
	"testing"
	"time"
)

func TestCheckDropsSilentClients(t *testing.T) {
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	srv := NewServer(ln.Addr().String())
	go srv.Serve(ln)
	defer srv.Close()

	conn, err := net.Dial("tcp", ln.Addr().String())
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	conn.Write([]byte("GET /healthz HTTP/1.1\r\nHost: x\r\n")) // half a request, then nothing
	conn.SetReadDeadline(time.Now().Add(6 * time.Second))
	start := time.Now()
	io.Copy(io.Discard, conn)
	if took := time.Since(start); took > 5*time.Second {
		t.Fatalf("the server kept a silent connection open for %v", took.Round(time.Second))
	}

	resp, err := http.Get("http://" + ln.Addr().String() + "/report")
	if err != nil {
		t.Fatalf("/report fails: %v", err)
	}
	body, _ := io.ReadAll(resp.Body)
	resp.Body.Close()
	if string(body) != "report done\n" {
		t.Fatalf("/report answered %q", body)
	}
}
EOF
if ! out=$(timeout 120 go test -count=1 -run 'TestCheck' . 2>&1); then
  echo "✗ The check's tests fail:"; echo "$out" | grep -E -- '--- FAIL|_test.go|panic|cannot|undefined' | head -n 10; exit 1
fi
echo "✓ The server drops connections that go quiet, and still serves slow reports."
