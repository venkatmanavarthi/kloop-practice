set -e
cd "$LAB_DIR"
# Like pkill -f, but never this script's own shell (its text names the processes it stops).
stop_procs() { sig=$1; for p in $(pgrep -f "$2"); do [ "$p" = "$$" ] || kill "$sig" "$p" 2>/dev/null; done; true; }
stop_procs -TERM '[t]humb-supervisor' || true
setsid /lab/bin/thumb-supervisor >/dev/null 2>&1 </dev/null &
sleep 1
