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
home=$(wget -q -T 3 -O - http://localhost:8080/ 2>&1)
case "$home" in *"<h1>Shop</h1>"*) ;; *) fail "localhost:8080/ doesn't serve the shop's home page: $home" ;; esac
if ! works; then echo "✗ The home page works, but /cgi-bin/api doesn't."; status; exit 1; fi
echo "✓ The site is back, including its CGI script."
