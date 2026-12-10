cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
start() {
  out=$(./run.sh 2>&1) || { echo "✗ ./run.sh fails:"; echo "$out" | tail -n 3; exit 1; }
  sleep 2
  [ "$(docker inspect -f '{{.State.Running}}' web 2>/dev/null)" = true ] || fail "The web container isn't running. docker logs web says: $(docker logs web 2>&1 | tail -n 1)"
}
page() { wget -q -T 3 -O - "http://localhost:8080$1" 2>/dev/null; }
start
page / | grep -q "Corner Shop" || fail "localhost:8080 doesn't answer with the shop's home page."
echo "✓ localhost:8080 reaches the web server inside the container."
