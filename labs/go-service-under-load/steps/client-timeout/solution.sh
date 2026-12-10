set -e
cd "$LAB_DIR"
cat > upstream.go <<'EOF'
package main

import (
	"bufio"
	"fmt"
	"io"
	"net/http"
	"strings"
	"time"
)

// UpstreamURL is the pricing service the gateway calls.
var UpstreamURL = "http://pricing.internal"

var client = &http.Client{Timeout: 2 * time.Second}

// FetchPrice asks the pricing service for one SKU's price. The answer's first line is the price;
// the rest is metadata the gateway doesn't need.
func FetchPrice(sku string) (string, error) {
	resp, err := client.Get(UpstreamURL + "/price/" + sku)
	if err != nil {
		return "", err
	}
	defer func() {
		// Read to the end and close, so the connection can be reused.
		io.Copy(io.Discard, resp.Body)
		resp.Body.Close()
	}()
	if resp.StatusCode != http.StatusOK {
		return "", fmt.Errorf("pricing: %s", resp.Status)
	}
	line, err := bufio.NewReader(resp.Body).ReadString('\n')
	if err != nil {
		return "", err
	}
	return strings.TrimSpace(line), nil
}
EOF
