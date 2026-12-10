cd "$LAB_DIR"
now() { awk '{printf "%d", $1 * 1000}' /proc/uptime; }
fail() { echo "✗ $1"; exit 1; }
./run.sh >/dev/null 2>&1
sleep 12
docker inspect ticker >/dev/null 2>&1 || fail "There's no ticker container after ./run.sh."
driver=$(docker inspect -f '{{.HostConfig.LogConfig.Type}}' ticker)
docker logs --tail 1 ticker 2>/dev/null | grep -q tick || fail "docker logs ticker shows nothing (log driver: $driver). Keep the logs, just cap them."
size=$(docker inspect -f '{{index .HostConfig.LogConfig.Config "max-size"}}' ticker)
case "$size" in ""|"<no value>") fail "The ticker's logs aren't capped: there's no max-size." ;; esac
dir=$(dirname "$(docker inspect -f '{{.LogPath}}' ticker)")
used=$(du -sk "$dir" | cut -f1)
[ "$used" -le 20480 ] || fail "The ticker's logs already use $((used / 1024)) MB. Cap them at a few MB."
echo "✓ The ticker's logs rotate at $size, using $((used / 1024)) MB now."
