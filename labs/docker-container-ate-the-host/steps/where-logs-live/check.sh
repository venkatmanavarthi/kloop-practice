cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(docker inspect -f '{{.LogPath}}' worker 2>/dev/null)
[ -n "$want" ] || fail "There's no worker container: run ./run.sh."
[ "$(tr -d '\n' < notes/logpath.txt 2>/dev/null)" = "$want" ] || fail "notes/logpath.txt isn't the worker's log path (it changes when ./run.sh recreates the container)."
echo "✓ worker's logs are kept in $want."
