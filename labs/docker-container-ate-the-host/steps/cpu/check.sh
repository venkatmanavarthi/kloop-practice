cd "$LAB_DIR"
now() { awk '{printf "%d", $1 * 1000}' /proc/uptime; }
fail() { echo "✗ $1"; exit 1; }
./run.sh >/dev/null 2>&1
sleep 2
for i in 1 2 3; do
  start=$(now)
  out=$(wget -q -T 20 -O - http://localhost:8080/cgi-bin/report 2>&1) || fail "/cgi-bin/report doesn't answer: $out"
  ms=$(( $(now) - start ))
  [ "$ms" -lt 1000 ] || fail "A report took ${ms} ms. Get it under a second."
done
cpus=$(docker inspect -f '{{.HostConfig.NanoCpus}}' api)
[ "$cpus" -gt 0 ] || fail "Reports are fast, but the api has no CPU limit. Keep one."
echo "✓ Reports take ${ms} ms, with a limit of $(awk "BEGIN{print $cpus/1e9}") CPUs."
