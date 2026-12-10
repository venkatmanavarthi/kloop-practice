cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker rm -f shop >/dev/null 2>&1
docker rmi -f shop:v2 shop:latest >/dev/null 2>&1
out=$(./build.sh 2>&1) || { echo "✗ ./build.sh fails:"; echo "$out" | grep -iE 'error|failed' | head -n 3; exit 1; }
out=$(./run.sh 2>&1) || { echo "✗ ./run.sh fails:"; echo "$out" | tail -n 2; exit 1; }
sleep 2
[ "$(docker inspect -f '{{.State.Running}}' shop 2>/dev/null)" = true ] || fail "The container isn't running: $(docker ps -a --filter name=shop --format '{{.Status}}')"
wget -q -T 3 -O - http://localhost:8080/ 2>/dev/null | grep -q "Welcome to the shop" || fail "localhost:8080 doesn't answer with the shop's home page."
echo "✓ The server runs in the foreground, and the container keeps running."
