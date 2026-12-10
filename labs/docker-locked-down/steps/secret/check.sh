cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
up() {
  ./run.sh >/dev/null 2>&1
  for i in $(seq 1 15); do
    wget -q -T 2 -O - http://localhost:8080/ 2>/dev/null | grep -q '<h1>Shop' && return 0
    sleep 1
  done
  echo "✗ After ./run.sh, the shop doesn't answer on localhost:8080. docker logs shop:"
  docker logs shop 2>&1 | tail -n 5 | sed 's/^/  /'
  exit 1
}
hc() { docker inspect -f "$1" shop; }
readonly_ok() { [ "$(hc '{{.HostConfig.ReadonlyRootfs}}')" = true ] || fail "The root filesystem isn't read-only any more (policy rule 1)."; }
caps_ok() {
  [ "$(hc '{{.HostConfig.Privileged}}')" = false ] || fail "The container is privileged: that switches every protection off (policy rule 2)."
  hc '{{.HostConfig.CapDrop}}' | grep -qi all || fail "The container doesn't drop all capabilities (policy rule 2)."
  for c in $(hc '{{range .HostConfig.CapAdd}}{{.}} {{end}}'); do
    case "$(echo "$c" | tr a-z A-Z | sed 's/^CAP_//')" in CHOWN|SETUID|SETGID) ;; *) fail "It adds back $c, which the app doesn't need." ;; esac
  done
}
grep -q 'pg-7Hq2x' run.sh && fail "The password is still written in run.sh."
up
readonly_ok
caps_ok
docker inspect shop | grep -q 'pg-7Hq2x' && fail "The password still shows up in docker inspect shop."
echo "✓ The shop reads its password from a mounted file, and docker inspect shows no secret."
