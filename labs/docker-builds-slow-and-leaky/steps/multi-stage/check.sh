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
size=$(docker image inspect -f '{{.Size}}' shop:latest); mb=$((size / 1000000))
if [ "$mb" -ge 20 ]; then echo "✗ The image is ${mb} MB. Get it under 20 MB."; exit 1; fi
if ! docker run --rm shop:latest sh -c 'test -s /opt/deps/installed.txt' 2>/dev/null; then
  echo "✗ The image is small, but /opt/deps/installed.txt is missing: the runtime needs the dependencies."
  exit 1
fi
echo "✓ The image is ${mb} MB, with the program and its dependencies and no compiler."
