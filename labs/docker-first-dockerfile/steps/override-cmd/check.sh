cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker inspect peek >/dev/null 2>&1 || fail "There's no container called peek (docker ps -a)."
[ "$(docker inspect -f '{{.Config.Image}}' peek)" = shop:v2 ] || fail "peek wasn't made from shop:v2."
[ "$(docker inspect -f '{{.State.ExitCode}}' peek)" = 0 ] || fail "peek's command failed: $(docker logs peek 2>&1 | tail -n 1)"
docker logs peek 2>&1 | grep -q "<h1>" || fail "peek's logs don't show index.html."
echo "✓ peek ran your command instead of the image's CMD."
