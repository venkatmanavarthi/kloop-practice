cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker inspect flaky >/dev/null 2>&1 || fail "There's no container called flaky."
for i in $(seq 1 20); do [ "$(docker inspect -f '{{.State.Status}}' flaky)" = exited ] && break; sleep 1; done
[ "$(docker inspect -f '{{.HostConfig.RestartPolicy.Name}}' flaky)" = on-failure ] || fail "flaky's restart policy isn't on-failure."
n=$(docker inspect -f '{{.RestartCount}}' flaky)
[ "$n" = 3 ] || fail "flaky was restarted $n times, not 3."
echo "✓ Docker restarted flaky 3 times, then gave up."
