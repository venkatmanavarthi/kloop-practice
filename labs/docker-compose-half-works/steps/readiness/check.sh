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
if ! works; then
  echo "✗ After one docker compose up, the shop doesn't serve the menu."; status; exit 1
fi
restarts=$(docker inspect -f '{{.RestartCount}}' "$(docker compose ps -q api)")
[ "$restarts" = 0 ] || fail "The shop works, but only because the api restarted $restarts times. Make it wait for the database instead."
docker compose config | grep -q 'condition: service_healthy' || fail "The shop came up this time, but nothing makes api wait for a healthy db."
echo "✓ The api waits for a healthy database, and the shop comes up on the first try."
