cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
# body HOST PATH: the body the edge returns (empty on an error status).
body() { wget -qO- -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>/dev/null; }
# serves HOST PATH TEXT: waits up to 20s for the edge to return TEXT (routes take a moment to load).
serves() { i=0; while [ $i -lt 10 ]; do body "$1" "$2" | grep -q "$3" && return 0; i=$((i + 1)); sleep 2; done; return 1; }
status() { wget -qSO /dev/null -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>&1 | grep -m1 'HTTP/' | sed 's/^ *//'; }
kubectl -n shop get ingress api >/dev/null 2>&1 || fail "There's no Ingress called api in shop. Fix it rather than replace it."
serves api.shop.example /api/orders '"from": "api"' || fail "api.shop.example/api/orders doesn't reach the api: $(status api.shop.example /api/orders). Class: $(kubectl -n shop get ingress api -o jsonpath='{.spec.ingressClassName}')."
serves shop.example / storefront || fail "shop.example no longer reaches the storefront."
echo "✓ The api Ingress is served by a controller this cluster runs."
