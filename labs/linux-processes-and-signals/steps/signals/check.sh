cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
sleep 1
pgrep -f '/lab/bin/[t]icker' >/dev/null && fail "ticker is still running."
grep -q 'got SIGTERM' logs/ticker.log 2>/dev/null || fail "ticker stopped without saving: it was killed with a signal it can't catch. Reset the step and use SIGTERM."
echo "✓ ticker got SIGTERM, saved its count and exited."
