cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
status() {
  echo
  echo "docker compose ps -a:"
  docker compose ps -a --format '  {{.Service}}: {{.State}} {{.Status}}' 2>/dev/null
  logs=$(docker compose logs --no-log-prefix api 2>&1 | tail -n 3)
  [ -n "$logs" ] && { echo "api logs:"; echo "$logs" | sed 's/^/  /'; }
}
up() {
  docker compose down --remove-orphans >/dev/null 2>&1
  if ! out=$(docker compose up -d --build "$@" 2>&1); then
    echo "✗ docker compose up fails:"; echo "$out" | tail -n 8; exit 1
  fi
}
works() {
  for i in $(seq 1 25); do
    body=$(wget -q -T 2 -O - http://localhost:8080/cgi-bin/api 2>/dev/null) && case "$body" in *served_by*) return 0 ;; esac
    sleep 1
  done
  return 1
}
up
if ! out=$(docker compose up -d --scale api=3 2>&1); then
  echo "✗ docker compose up -d --scale api=3 fails:"; echo "$out" | tail -n 4; exit 1
fi
running=$(docker compose ps -q api | wc -l)
[ "$running" -ge 3 ] || fail "Only $running api containers are running."
works || { echo "✗ With three apis, the website can't reach the api."; status; exit 1; }
seen=$(for i in $(seq 1 30); do wget -q -T 2 -O - http://localhost:8080/cgi-bin/api 2>/dev/null | sed -n 's/.*"served_by": "\([^"]*\)".*/\1/p'; done | sort -u | wc -l)
[ "$seen" -ge 2 ] || fail "All 30 calls went to the same api container."
echo "✓ Three apis run, and the website's calls were served by $seen of them."
