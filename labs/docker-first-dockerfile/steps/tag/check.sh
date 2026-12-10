cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
a=$(docker image inspect -f '{{.Id}}' shop:v2 2>/dev/null); b=$(docker image inspect -f '{{.Id}}' shop:stable 2>/dev/null)
[ -n "$b" ] || fail "There's no image shop:stable."
[ "$a" = "$b" ] || fail "shop:stable isn't the same image as shop:v2."
echo "✓ shop:v2 and shop:stable are two names for one image."
