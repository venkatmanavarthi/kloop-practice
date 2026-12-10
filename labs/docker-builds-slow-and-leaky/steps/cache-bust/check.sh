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
timed_build
if [ "$took" -ge 6 ]; then
  echo "✗ A second ./build.sh with nothing changed took ${took}s: the cache is being busted."
  exit 1
fi
label=$(docker image inspect -f '{{index .Config.Labels "build-id"}}' shop:latest)
case "$label" in ""|dev|"<no value>") echo "✗ The image has no build-id label from ./build.sh any more (got \"$label\")."; exit 1 ;; esac
runs "Hello from the shop"
echo "✓ An unchanged rebuild takes ${took}s, and the image is still labelled build-id=$label."
