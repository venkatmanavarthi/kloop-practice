set -e
cd "$LAB_DIR"
cat > server.go <<'EOF'
package main

import (
	"fmt"
	"net/http"
	"time"
)

// NewServer builds the gateway's HTTP server.
func NewServer(addr string) *http.Server {
	mux := http.NewServeMux()
	mux.HandleFunc("/healthz", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintln(w, "ok")
	})
	// A slow endpoint: reports take about a second.
	mux.HandleFunc("/report", func(w http.ResponseWriter, r *http.Request) {
		time.Sleep(time.Second)
		fmt.Fprintln(w, "report done")
	})
	mux.HandleFunc("/price/", func(w http.ResponseWriter, r *http.Request) {
		p, err := FetchPrice(r.URL.Path[len("/price/"):])
		if err != nil {
			http.Error(w, err.Error(), http.StatusBadGateway)
			return
		}
		fmt.Fprintln(w, p)
	})
	return &http.Server{
		Addr:              addr,
		Handler:           mux,
		ReadHeaderTimeout: 2 * time.Second,
		ReadTimeout:       10 * time.Second,
		WriteTimeout:      10 * time.Second,
		IdleTimeout:       60 * time.Second,
	}
}
EOF
