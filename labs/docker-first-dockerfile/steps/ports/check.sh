cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' random-port 2>/dev/null)" = true ] || fail "There's no running container called random-port."
[ "$(docker inspect -f '{{.HostConfig.PublishAllPorts}}' random-port)" = true ] || fail "random-port wasn't started with -P."
port=$(docker port random-port 80 | head -n 1 | sed 's/.*://')
wget -q -T 3 -O - "http://localhost:$port/" | grep -q "<h1>" || fail "localhost:$port doesn't answer."
echo "✓ -P published the exposed port 80 on host port $port."
