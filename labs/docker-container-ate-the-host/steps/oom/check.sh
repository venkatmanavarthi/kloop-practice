cd "$LAB_DIR"
now() { awk '{printf "%d", $1 * 1000}' /proc/uptime; }
fail() { echo "✗ $1"; exit 1; }
./run.sh >/dev/null 2>&1
sleep 10
state=$(docker inspect -f '{{.State.Status}} {{.State.OOMKilled}} {{.State.ExitCode}}' worker 2>/dev/null) || fail "There's no worker container after ./run.sh."
case "$state" in
  "running false 0") ;;
  *true*) fail "The worker was OOM-killed (state: $state). Last log: $(docker logs worker 2>&1 | tail -n 1)" ;;
  *) fail "The worker isn't running (state: $state). Last log: $(docker logs worker 2>&1 | tail -n 1)" ;;
esac
limit=$(docker inspect -f '{{.HostConfig.Memory}}' worker)
[ "$limit" -gt 0 ] || fail "The worker runs, but with no memory limit. Keep one."
[ "$limit" -le 536870912 ] || fail "The memory limit is $((limit / 1048576)) MB. Fit the batch to a sane limit (256 MB at most) instead."
docker logs worker 2>&1 | grep -q "done" || fail "The worker hasn't finished a batch yet."
echo "✓ The worker finishes its batches within a $((limit / 1048576)) MB limit."
