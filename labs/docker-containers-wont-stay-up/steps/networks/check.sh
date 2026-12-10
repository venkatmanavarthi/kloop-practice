cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker inspect probe >/dev/null 2>&1 || fail "There's no container called probe (docker ps -a)."
docker inspect -f '{{range $k, $v := .NetworkSettings.Networks}}{{$k}} {{end}}' probe | grep -qw shop || fail "probe isn't on the shop network."
[ "$(docker inspect -f '{{.State.ExitCode}}' probe)" = 0 ] || fail "probe's request failed: $(docker logs probe 2>&1 | tail -n 1)"
echo "✓ probe reached the api by name, over the shop network."
