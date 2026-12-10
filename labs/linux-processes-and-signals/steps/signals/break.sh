set -e
cd "$LAB_DIR"
# Like pkill -f, but never this script's own shell (its text names the processes it stops).
stop_procs() { sig=$1; for p in $(pgrep -f "$2"); do [ "$p" = "$$" ] || kill "$sig" "$p" 2>/dev/null; done; true; }
mkdir -p logs && rm -f logs/ticker.log
stop_procs -TERM '/lab/bin/[t]icker' || true
setsid /lab/bin/ticker >/dev/null 2>&1 </dev/null &
sleep 0.5
