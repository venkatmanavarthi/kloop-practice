cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
free=$(df -k --output=avail /data | tail -n 1)
[ "$free" -ge 8192 ] || fail "Only $((free / 1024)) MB free on /data. lsof +L1 lists files that are deleted but still open."
out=$(./save-order.sh 2>&1) || fail "./save-order.sh fails: $out"
rm -f "${out#saved }"
echo "✓ The space is back: $((free / 1024)) MB free."
