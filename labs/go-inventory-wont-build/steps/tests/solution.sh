set -e
cd "$LAB_DIR"
cat > hello/sumto.go <<'EOF'
package main

func sumTo(n int) int {
	sum := 0
	for i := 1; i <= n; i++ {
		sum += i
	}
	return sum
}
EOF
cat > hello/sum_test.go <<'EOF'
package main

import "testing"

func TestSum(t *testing.T) {
	cases := []struct{ n, want int }{{1, 1}, {4, 10}, {10, 55}}
	for _, c := range cases {
		if got := sumTo(c.n); got != c.want {
			t.Errorf("sumTo(%d) = %d, want %d", c.n, got, c.want)
		}
	}
}
EOF
