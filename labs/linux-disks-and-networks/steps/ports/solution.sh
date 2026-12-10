set -e
cd "$LAB_DIR"
setsid nc -lk 9000 >/dev/null 2>&1 </dev/null &
sleep 0.5
