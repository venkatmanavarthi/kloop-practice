cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
# body HOST PATH: the body the edge returns (empty on an error status).
body() { wget -qO- -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>/dev/null; }
# serves HOST PATH TEXT: waits up to 20s for the edge to return TEXT (routes take a moment to load).
serves() { i=0; while [ $i -lt 10 ]; do body "$1" "$2" | grep -q "$3" && return 0; i=$((i + 1)); sleep 2; done; return 1; }
status() { wget -qSO /dev/null -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>&1 | grep -m1 'HTTP/' | sed 's/^ *//'; }
kubectl -n shop get ingress shop >/dev/null 2>&1 || fail "There's no Ingress called shop in the shop namespace."
kubectl -n shop get ingress shop -o jsonpath='{.spec.rules[*].host}' | grep -qx 'shop.example' || fail "The shop Ingress has no rule for the host shop.example."
serves shop.example / storefront || fail "The edge doesn't return the storefront for shop.example: $(status shop.example /)."
echo "✓ shop.example reaches the storefront through the edge."
