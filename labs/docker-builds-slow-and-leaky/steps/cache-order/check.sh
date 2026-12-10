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
cp app/src/greeting.txt /tmp/greeting.bak
echo "Hello from the shop! ($(date +%s))" > app/src/greeting.txt
timed_build
expected=$(cat app/src/greeting.txt)
cp /tmp/greeting.bak app/src/greeting.txt
runs "$expected"
if [ "$took" -ge 6 ]; then
  echo "✗ After changing only app/src/greeting.txt, the build took ${took}s: the dependency install ran again."
  exit 1
fi
echo "✓ A source change rebuilds in ${took}s: the dependency layer comes from the cache."
