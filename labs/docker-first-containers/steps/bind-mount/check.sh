cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
start() {
  out=$(./run.sh 2>&1) || { echo "✗ ./run.sh fails:"; echo "$out" | tail -n 3; exit 1; }
  sleep 2
  [ "$(docker inspect -f '{{.State.Running}}' web 2>/dev/null)" = true ] || fail "The web container isn't running. docker logs web says: $(docker logs web 2>&1 | tail -n 1)"
}
page() { wget -q -T 3 -O - "http://localhost:8080$1" 2>/dev/null; }
start
page /specials/today.html | grep -q "<h2>" || fail "localhost:8080/specials/today.html doesn't serve specials/today.html."
cp specials/today.html /tmp/today.bak
echo "<h2>check-$$</h2>" > specials/today.html
got=$(page /specials/today.html); cp /tmp/today.bak specials/today.html
case "$got" in *"check-$$"*) ;; *) fail "After specials/today.html changed, the page still showed the old version: is it copied instead of mounted?" ;; esac
echo "✓ The specials folder is mounted: edits show up straight away."
