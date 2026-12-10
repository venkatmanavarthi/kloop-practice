cd "$LAB_DIR"
out=$(timeout 30 go run . 2>&1)
code=$?
if [ $code -eq 124 ]; then
  echo "✗ go run . hangs: it didn't finish within 30 seconds."
  exit 1
fi
if [ $code -ne 0 ]; then
  echo "✗ go run . still fails:"
  echo "$out" | head -n 20
  exit 1
fi
if [ "$out" != "$(cat <<'EOF'
apple    5
date     2
fig      7
kiwi     3
lime     6
mango    1
pear     7
plum     2
TOTAL   33
EOF
)" ]; then
  echo "✗ go run . printed something unexpected:"
  echo "$out"
  exit 1
fi
if ! grep -q 'go func' internal/orders/orders.go; then
  echo "✗ It works, but Totals no longer uses goroutines. Keep the concurrency and fix the waiting."
  exit 1
fi
echo "✓ No more deadlock: every send has a receiver, and the report adds up."
