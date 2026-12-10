set -e
cd "$LAB_DIR"
# Like pkill -f, but never this script's own shell (its text names the processes it stops).
stop_procs() { sig=$1; for p in $(pgrep -f "$2"); do [ "$p" = "$$" ] || kill "$sig" "$p" 2>/dev/null; done; true; }
stop_procs -TERM '[t]racer' || true
mkdir -p /var/tmp/bin
cat > /var/tmp/bin/tracer <<'EOF'
#!/bin/bash
# Writes trace output to a log it keeps open.
exec 3>>/data/logs/trace.log
while :; do sleep 5 3>&-; echo "$(date +%T) trace" >&3; done
EOF
chmod +x /var/tmp/bin/tracer
fallocate -l 15M /data/logs/trace.log 2>/dev/null || head -c 15728640 /dev/zero > /data/logs/trace.log
setsid /var/tmp/bin/tracer >/dev/null 2>&1 </dev/null &
sleep 0.5
rm -f /data/logs/trace.log
