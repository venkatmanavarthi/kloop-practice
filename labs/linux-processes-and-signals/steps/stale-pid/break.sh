set -e
cd "$LAB_DIR"
# Like pkill -f, but never this script's own shell (its text names the processes it stops).
stop_procs() { sig=$1; for p in $(pgrep -f "$2"); do [ "$p" = "$$" ] || kill "$sig" "$p" 2>/dev/null; done; true; }
kill -9 "$(cat run/worker.pid 2>/dev/null)" 2>/dev/null || stop_procs -9 '/lab/bin/[w]orker' || true
cat > services.sh <<'EOF'
#!/bin/bash
# Starts and stops the shop's services: ./services.sh start|stop|restart [web|worker]
cd "$(dirname "$0")"
mkdir -p run logs

start() {
  case "$1" in
    web)    cmd=(busybox httpd -f -p 8080 -h /lab/www) ;;
    worker) cmd=(/lab/bin/worker) ;;
  esac
  if [ -f "run/$1.pid" ]; then
    echo "$1: already running (run/$1.pid exists)"
    return 1
  fi
  setsid "${cmd[@]}" >>"logs/$1.out" 2>&1 </dev/null &
  echo $! > "run/$1.pid"
  sleep 0.5
  if ! kill -0 "$(cat "run/$1.pid")" 2>/dev/null; then
    echo "$1: failed to start: $(tail -n 1 "logs/$1.out")"
    rm -f "run/$1.pid"
    return 1
  fi
  echo "$1: started"
}

stop() {
  [ -f "run/$1.pid" ] || { echo "$1: not running"; return 0; }
  kill "$(cat "run/$1.pid")" 2>/dev/null || true
  rm -f "run/$1.pid"
  echo "$1: stopped"
}

action=$1; shift
services=("${@:-web}"); [ $# -eq 0 ] && services=(web worker)
for s in "${services[@]}"; do
  case "$action" in
    start) start "$s" ;;
    stop) stop "$s" ;;
    restart) stop "$s"; start "$s" ;;
    *) echo "usage: ./services.sh start|stop|restart [web|worker]"; exit 2 ;;
  esac
done
EOF
chmod +x services.sh
