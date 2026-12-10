set -e
cd "$LAB_DIR"
docker rm -f greeter >/dev/null 2>&1 || true
docker run --name greeter -e GREETING=hello busybox:1.36 sh -c 'echo "$GREETING from a container"' >/dev/null
