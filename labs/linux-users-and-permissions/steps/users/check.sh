cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
getent group shop >/dev/null || fail "There's no group called shop."
for u in alice bob; do id -nG $u | tr ' ' '\n' | grep -qx shop || fail "$u isn't in the shop group."; done
echo "✓ alice and bob are in shop."
