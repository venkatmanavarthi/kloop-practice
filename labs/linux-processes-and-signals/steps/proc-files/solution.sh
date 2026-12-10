set -e
cd "$LAB_DIR"
mkdir -p notes
ls -l /proc/$(pgrep -of '/lab/bin/[w]orker')/fd | awk '/\.log$/ {print $NF}' | head -n 1 > notes/worker-log.txt
