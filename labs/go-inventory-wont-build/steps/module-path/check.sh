cd "$LAB_DIR"
if ! out=$(go build ./... 2>&1); then
  echo "✗ go build ./... still fails:"
  echo "$out"
  exit 1
fi
out=$(timeout 30 go run . 2>&1) || { echo "✗ It builds, but go run . fails:"; echo "$out"; exit 1; }
if [ "$out" != "$(cat <<'EOF'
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
)" ]; then
  echo "✗ go run . printed something unexpected:"
  echo "$out"
  exit 1
fi
echo "✓ The module path and the imports agree, and the report runs."
