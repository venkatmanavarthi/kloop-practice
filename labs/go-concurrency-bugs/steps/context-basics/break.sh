set -e
cd "$LAB_DIR"
mkdir -p notes
mkdir -p learn/ctxdemo
cat > learn/ctxdemo/main.go <<'EOF'
// Waits for slow work, but only as long as the context allows.
package main

import (
	"context"
	"fmt"
	"time"
)

func main() {
	ctx, cancel := context.WithTimeout(context.Background(), 200*time.Millisecond)
	defer cancel()
	select {
	case <-time.After(time.Second):
		fmt.Println("the slow work finished")
	case <-ctx.Done():
		fmt.Println(ctx.Err())
	}
}
EOF
