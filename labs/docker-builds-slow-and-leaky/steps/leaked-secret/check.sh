cd "$LAB_DIR"
build() {
  if ! out=$(sh build.sh 2>&1); then echo "✗ ./build.sh fails:"; echo "$out" | tail -n 15; exit 1; fi
}
timed_build() {
  start=$(date +%s); build; took=$(( $(date +%s) - start ))
}
runs() {
  out=$(docker run --rm shop:latest 2>&1)
  case "$out" in *"$1"*) ;; *) echo "✗ The image runs, but prints: $out"; exit 1 ;; esac
}
build
runs "Hello from the shop"
if ! docker run --rm shop:latest sh -c 'test -s /opt/deps/installed.txt' 2>/dev/null; then
  echo "✗ /opt/deps/installed.txt is missing: did the dependency install still get its token?"; exit 1
fi
leaks=$(docker save shop:latest | grep -a -c 'lab-registry-token-9f2c7e' || true)
if [ "$leaks" != 0 ]; then
  echo "✗ The token is still inside the image ($leaks matches in docker save)."
  exit 1
fi
if docker history --no-trunc shop:latest | grep -q 'lab-registry-token-9f2c7e'; then
  echo "✗ The token shows up in the image history (a build arg or ENV?)."; exit 1
fi
echo "✓ The dependencies install with the token, and the image holds no trace of it."
