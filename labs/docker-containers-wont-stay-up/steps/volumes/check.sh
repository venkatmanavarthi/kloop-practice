cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker volume inspect notes >/dev/null 2>&1 || fail "There's no volume called notes."
out=$(docker run --rm -v notes:/data busybox:1.36 cat /data/hello.txt 2>&1) || fail "The notes volume has no hello.txt."
echo "✓ The notes volume holds: $out"
