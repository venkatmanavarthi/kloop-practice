package quote

import (
	"context"
	"errors"
	"fmt"
	"net/http"
	"net/http/httptest"
	"testing"
	"time"
)

func fakeSupplier(delay time.Duration) *httptest.Server {
	return httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		select {
		case <-time.After(delay):
			fmt.Fprintln(w, "250")
		case <-r.Context().Done():
		}
	}))
}

func TestFastSupplier(t *testing.T) {
	s := fakeSupplier(0)
	defer s.Close()
	SupplierURL = s.URL
	if p, err := Fetch(context.Background(), "apple"); err != nil || p != 250 {
		t.Fatalf("Fetch = %d, %v; want 250", p, err)
	}
}

func TestHonoursDeadline(t *testing.T) {
	s := fakeSupplier(3 * time.Second)
	defer s.Close()
	SupplierURL = s.URL
	ctx, cancel := context.WithTimeout(context.Background(), 300*time.Millisecond)
	defer cancel()
	start := time.Now()
	_, err := Fetch(ctx, "apple")
	if took := time.Since(start); took > time.Second {
		t.Fatalf("Fetch with a 300ms deadline took %v", took.Round(time.Millisecond))
	}
	if !errors.Is(err, context.DeadlineExceeded) {
		t.Fatalf("Fetch returned %v; want an error that errors.Is(err, context.DeadlineExceeded)", err)
	}
}
