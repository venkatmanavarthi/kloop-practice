cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
p=$(pgrep -of '/lab/bin/[w]orker') || fail "The worker isn't running: ./services.sh start worker"
want=$(ls -l /proc/$p/fd | awk '/\.log$/ {print $NF}' | head -n 1)
want=$(echo "$want")
got=$(tr -d ' \n' < notes/worker-log.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/worker-log.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/worker-log.txt says $got; that's not the worker's log file."
echo "✓ The worker writes to $want."
