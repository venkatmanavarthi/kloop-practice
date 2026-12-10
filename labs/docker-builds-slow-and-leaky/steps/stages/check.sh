cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker image inspect stages:1 >/dev/null 2>&1 || fail "There's no image stages:1. Build it: docker build -t stages:1 stages"
[ "$(grep -ciE '^FROM ' stages/Dockerfile)" -ge 2 ] || fail "stages/Dockerfile has only one stage."
grep -qiE 'COPY +--from=' stages/Dockerfile || fail "The final stage doesn't COPY --from the first."
docker run --rm stages:1 >/dev/null 2>&1 || fail "stages:1 fails when run."
echo "✓ stages:1 is built in two stages, and keeps only what the last one copied."
