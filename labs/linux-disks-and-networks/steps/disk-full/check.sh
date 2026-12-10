cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
n=$(ls /data/uploads/order-[0-9].pdf /data/uploads/order-10.pdf 2>/dev/null | wc -l)
[ "$n" = 10 ] || fail "Customers' uploads were deleted ($n of 10 left). Reset the step."
out=$(./save-order.sh 2>&1) || fail "./save-order.sh still fails: $out"
rm -f "${out#saved }"
free=$(df -k --output=avail /data | tail -n 1)
[ "$free" -ge 8192 ] || fail "Only $((free / 1024)) MB free on /data: the next few orders will fail again."
echo "✓ Orders save again, with $((free / 1024)) MB free."
