set -e
cd "$LAB_DIR"
cat > hello/sum.go <<'EOF'
package main

import "fmt"

func init() {
	results := make(chan int)
	go func() {
		sum := 0
		for i := 1; i <= 10; i++ {
			sum += i
		}
		results <- sum
	}()
	fmt.Println("sum", <-results)
}
EOF
