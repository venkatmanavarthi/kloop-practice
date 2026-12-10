cd "$LAB_DIR"
f=internal/search/zz_check_test.go
trap 'rm -f "$f"' EXIT
cat > "$f" <<'EOF'
package search

import (
	"context"
	"errors"
	"runtime"
	"testing"
	"time"
)

func answer(s string, d time.Duration) Backend {
	return func(ctx context.Context, q string) (string, error) {
		select {
		case <-time.After(d):
			return s, nil
		case <-ctx.Done():
			return "", ctx.Err()
		}
	}
}

func TestCheckFirstAnswerWins(t *testing.T) {
	r, err := First(context.Background(), "apple", answer("slow", 30*time.Millisecond), answer("fast", time.Millisecond))
	if err != nil || r != "fast" {
		t.Fatalf("First = %q, %v; want the fastest answer, \"fast\"", r, err)
	}
}

func TestCheckFailingBackendsTimeOut(t *testing.T) {
	fail := func(ctx context.Context, q string) (string, error) { return "", errors.New("down") }
	ctx, cancel := context.WithTimeout(context.Background(), 50*time.Millisecond)
	defer cancel()
	if _, err := First(ctx, "apple", fail, fail); err == nil {
		t.Fatal("First returned no error when every backend failed")
	}
}

func TestCheckNoLeakedGoroutines(t *testing.T) {
	before := runtime.NumGoroutine()
	for i := 0; i < 200; i++ {
		First(context.Background(), "apple", answer("a", time.Millisecond), answer("b", 5*time.Millisecond), answer("c", 10*time.Millisecond))
	}
	time.Sleep(100 * time.Millisecond)
	if leaked := runtime.NumGoroutine() - before; leaked > 5 {
		t.Fatalf("200 calls to First left %d goroutines behind", leaked)
	}
}
EOF
if ! out=$(timeout 120 go test -count=1 -run 'TestCheck' ./internal/search/ 2>&1); then
  echo "✗ The check's tests fail:"; echo "$out" | grep -E -- '--- FAIL|_test.go|panic' | head -n 10; exit 1
fi
echo "✓ First returns the fastest answer and leaves no goroutines behind."
