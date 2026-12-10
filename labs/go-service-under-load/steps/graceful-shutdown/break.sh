set -e
cd "$LAB_DIR"
cat > main.go <<'EOF'
package main

import "log"

func main() {
	srv := NewServer(":8080")
	log.Printf("gateway: listening on %s", srv.Addr)
	log.Fatal(srv.ListenAndServe())
}
EOF
