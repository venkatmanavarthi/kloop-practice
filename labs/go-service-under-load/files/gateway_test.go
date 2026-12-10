package main

import (
	"fmt"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync/atomic"
	"testing"
	"time"
)

func TestDropsSilentClients(t *testing.T) {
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

func TestReusesConnections(t *testing.T) {
	var conns int64
	s := httptest.NewUnstartedServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintln(w, "199")
		fmt.Fprint(w, strings.Repeat("metadata ", 8000))
	}))
	s.Config.ConnState = func(c net.Conn, st http.ConnState) {
		if st == http.StateNew {
			atomic.AddInt64(&conns, 1)
		}
	}
	s.Start()
	defer s.Close()
	UpstreamURL = s.URL
	for i := 0; i < 50; i++ {
		p, err := FetchPrice("apple")
		if err != nil || p != "199" {
			t.Fatalf("FetchPrice = %q, %v; want 199", p, err)
		}
	}
	if n := atomic.LoadInt64(&conns); n > 2 {
		t.Fatalf("50 sequential calls opened %d connections", n)
	}
}

func TestGivesUpOnHungUpstream(t *testing.T) {
	release := make(chan struct{})
	s := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		select {
		case <-release:
		case <-r.Context().Done():
		}
		fmt.Fprintln(w, "199")
	}))
	defer s.Close()
	defer close(release)
	UpstreamURL = s.URL
	done := make(chan error, 1)
	go func() {
		_, err := FetchPrice("apple")
		done <- err
	}()
	select {
	case err := <-done:
		if err == nil {
			t.Fatal("FetchPrice returned no error when the pricing service never answered")
		}
	case <-time.After(4 * time.Second):
		t.Fatal("FetchPrice was still waiting after 4s for a pricing service that never answers")
	}
}
