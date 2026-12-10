cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
a=$(getent hosts inventory.internal | awk '{print $1}' | head -n 1)
[ "$a" = 127.0.0.1 ] || fail "inventory.internal resolves to ${a:-nothing}, not 127.0.0.1."
echo "✓ inventory.internal resolves to 127.0.0.1."
