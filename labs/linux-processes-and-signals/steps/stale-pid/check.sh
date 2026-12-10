cd "$LAB_DIR"
# Like pkill -f, but never this script's own shell (its text names the processes it stops).
stop_procs() { sig=$1; for p in $(pgrep -f "$2"); do [ "$p" = "$$" ] || kill "$sig" "$p" 2>/dev/null; done; true; }
fail() { echo "✗ $1"; exit 1; }
pgrep -f '/lab/bin/[w]orker' >/dev/null || fail "The worker isn't running."
# Crash it the same way, and see if ./services.sh brings it back.
stop_procs -9 '/lab/bin/[w]orker'; sleep 0.5
out=$(./services.sh start worker 2>&1)
pgrep -f '/lab/bin/[w]orker' >/dev/null || fail "After a crash, ./services.sh start worker says: $out"
echo "✓ ./services.sh starts a crashed service again, instead of trusting a stale pid file."
