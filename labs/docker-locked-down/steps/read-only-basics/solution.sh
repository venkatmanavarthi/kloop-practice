set -e
cd "$LAB_DIR"
docker rm -f scratchpad >/dev/null 2>&1 || true
docker run -d --name scratchpad --read-only --tmpfs /work busybox:1.36 sh -c "touch /work/ok && sleep 3600" >/dev/null
sleep 1
