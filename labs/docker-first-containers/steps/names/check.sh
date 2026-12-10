cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
start() {
  out=$(./run.sh 2>&1) || { echo "✗ ./run.sh fails:"; echo "$out" | tail -n 3; exit 1; }
  sleep 2
  [ "$(docker inspect -f '{{.State.Running}}' web 2>/dev/null)" = true ] || fail "The web container isn't running. docker logs web says: $(docker logs web 2>&1 | tail -n 1)"
}
page() { wget -q -T 3 -O - "http://localhost:8080$1" 2>/dev/null; }
start
start
start
page /specials/today.html | grep -q "<h2>" || fail "The specials page doesn't work any more."
echo "✓ ./run.sh replaces the container every time it runs."
