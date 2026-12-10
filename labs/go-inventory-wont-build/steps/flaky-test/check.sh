cd "$LAB_DIR"
if ! out=$(go test -count=30 ./... 2>&1); then
  echo "✗ go test -count=30 ./... fails at least once:"
  echo "$out" | head -n 25
  exit 1
fi
expected="$(cat <<'EOF'
apple    5
date     2
fig      7
kiwi     3
lime     6
mango    1
pear     7
plum     2
TOTAL   33
EOF
)"
for i in 1 2 3 4 5; do
  out=$(timeout 30 go run . 2>&1) || { echo "✗ go run . fails:"; echo "$out"; exit 1; }
  if [ "$out" != "$expected" ]; then
    echo "✗ On run $i of 5, the report came out in another order:"
    echo "$out"
    exit 1
  fi
done
echo "✓ The report is alphabetical on every run, and the tests pass 30 times out of 30."
