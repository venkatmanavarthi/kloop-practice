cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker inspect greeter >/dev/null 2>&1 || fail "There's no container called greeter (docker ps -a)."
g=$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' greeter | sed -n 's/^GREETING=//p')
[ -n "$g" ] || fail "greeter has no GREETING set with -e."
docker logs greeter 2>&1 | grep -qF "$g" || fail "greeter's logs don't show its GREETING ($g)."
echo "✓ greeter got GREETING=$g, and its logs show it."
