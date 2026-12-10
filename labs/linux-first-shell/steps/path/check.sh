cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
out=$(cd / && bash -ic 'shopctl status' 2>/dev/null) || fail "In a new terminal, shopctl status doesn't run. Is /lab/bin on PATH in ~/.bashrc?"
[ "$out" = "shop: running" ] || fail "shopctl status prints: $out"
echo "✓ New terminals find shopctl."
