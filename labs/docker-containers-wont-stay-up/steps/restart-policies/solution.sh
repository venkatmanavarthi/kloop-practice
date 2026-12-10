set -e
cd "$LAB_DIR"
docker rm -f flaky >/dev/null 2>&1 || true
docker run -d --name flaky --restart on-failure:3 busybox:1.36 sh -c 'echo "starting…"; exit 1' >/dev/null
for i in $(seq 1 20); do [ "$(docker inspect -f '{{.State.Status}}' flaky)" = exited ] && break; sleep 1; done
