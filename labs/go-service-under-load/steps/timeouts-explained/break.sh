set -e
cd "$LAB_DIR"
mkdir -p notes
mkdir -p learn/slowclient
cat > learn/slowclient/main.go <<'EOF'
// Calls a server that never answers, with a client that gives up after a second.
package main

import (
	"fmt"
	"net/http"
	"net/http/httptest"
	"time"
)

func main() {
	stuck := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		time.Sleep(time.Minute)
	}))
	client := &http.Client{Timeout: time.Second}
	start := time.Now()
	_, err := client.Get(stuck.URL)
	fmt.Printf("after %.1fs: %v\n", time.Since(start).Seconds(), err)
	stuck.CloseClientConnections()
}
EOF
