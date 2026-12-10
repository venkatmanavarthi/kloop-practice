cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker image inspect hello:1 >/dev/null 2>&1 || fail "There's no image hello:1. Build it with: docker build -t hello:1 hello"
out=$(docker run --rm hello:1 2>&1) || fail "docker run --rm hello:1 fails: $out"
[ -n "$out" ] || fail "hello:1 runs, but prints nothing."
grep -qF "$(head -n 1 hello/message.txt 2>/dev/null)" <<EOF || fail "hello:1 doesn't print hello/message.txt."
$out
EOF
echo "✓ You built hello:1 from your own Dockerfile. It prints: $out"
