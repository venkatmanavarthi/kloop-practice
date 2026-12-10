cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker image inspect shop >/dev/null 2>&1 || fail "Build the image first: docker build -t shop app"
want=$(docker images --format '{{.Size}}' shop:latest)
got=$(tr -d ' \n' < notes/size.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/size.txt is empty."
[ "$got" = "$want" ] || fail "notes/size.txt says $got; docker images says shop is $want. (Rebuilt since? Check again.)"
echo "✓ shop is $want, and you know how to find which layer makes it that size."
