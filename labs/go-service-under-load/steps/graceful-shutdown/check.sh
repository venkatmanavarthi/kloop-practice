cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
out=$(go build -o /tmp/gateway . 2>&1) || { echo "✗ go build fails:"; echo "$out" | head -n 10; exit 1; }
/tmp/gateway >/tmp/gateway.log 2>&1 &
pid=$!
trap 'kill -9 $pid 2>/dev/null' EXIT
for i in $(seq 1 50); do curl -sf localhost:8080/healthz >/dev/null && break; sleep 0.1; done
curl -sf localhost:8080/healthz >/dev/null || fail "The gateway doesn't answer on :8080: $(tail -n 2 /tmp/gateway.log)"
curl -s -o /tmp/report.out -w '%{http_code}' localhost:8080/report > /tmp/report.code 2>/dev/null &
req=$!
sleep 0.3
kill -TERM $pid
wait $req
code=$(cat /tmp/report.code)
[ "$code" = 200 ] && grep -q "report done" /tmp/report.out || fail "A /report request in flight during SIGTERM got: ${code:-no answer} $(cat /tmp/report.out 2>/dev/null)"
for i in $(seq 1 30); do kill -0 $pid 2>/dev/null || break; sleep 0.1; done
kill -0 $pid 2>/dev/null && fail "The gateway finished the request, but was still running 3 seconds after SIGTERM."
echo "✓ On SIGTERM the gateway finishes the request in flight, then exits."
