cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
# body HOST PATH: the body the edge returns (empty on an error status).
body() { wget -qO- -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>/dev/null; }
# serves HOST PATH TEXT: waits up to 20s for the edge to return TEXT (routes take a moment to load).
serves() { i=0; while [ $i -lt 10 ]; do body "$1" "$2" | grep -q "$3" && return 0; i=$((i + 1)); sleep 2; done; return 1; }
status() { wget -qSO /dev/null -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>&1 | grep -m1 'HTTP/' | sed 's/^ *//'; }
serves shop.example /api/orders '"from": "api"' || fail "shop.example/api/orders doesn't reach the api: $(status shop.example /api/orders)."
serves shop.example / storefront || fail "shop.example/ no longer shows the storefront."
body shop.example /apiary | grep -q '"from": "api"' && fail "/apiary goes to the api too. Only /api and what's under it should."
kubectl -n shop get ingress api >/dev/null 2>&1 || fail "The api Ingress is gone."
echo "✓ /api/... goes to the api, and every other path to the storefront."
