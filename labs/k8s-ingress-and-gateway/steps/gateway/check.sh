cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
# body HOST PATH: the body the edge returns (empty on an error status).
body() { wget -qO- -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>/dev/null; }
# serves HOST PATH TEXT: waits up to 20s for the edge to return TEXT (routes take a moment to load).
serves() { i=0; while [ $i -lt 10 ]; do body "$1" "$2" | grep -q "$3" && return 0; i=$((i + 1)); sleep 2; done; return 1; }
status() { wget -qSO /dev/null -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>&1 | grep -m1 'HTTP/' | sed 's/^ *//'; }
kubectl -n shop get gateway shop >/dev/null 2>&1 || fail "There's no Gateway called shop in the shop namespace."
[ "$(kubectl -n shop get gateway shop -o jsonpath='{.spec.gatewayClassName}')" = traefik ] || fail "The shop Gateway should use the traefik GatewayClass."
i=0; until [ "$(kubectl -n shop get gateway shop -o jsonpath='{.status.conditions[?(@.type=="Programmed")].status}')" = True ]; do
  i=$((i + 1)); [ $i -gt 10 ] && fail "The shop Gateway isn't Programmed: $(kubectl -n shop get gateway shop -o jsonpath='{.status.listeners[*].conditions[?(@.status=="False")].message}')"; sleep 2; done
kubectl -n shop get httproute www >/dev/null 2>&1 || fail "There's no HTTPRoute called www in the shop namespace."
kubectl -n shop get httproute www -o jsonpath='{.spec.hostnames[*]}' | grep -qw 'www.shop.example' || fail "The www route doesn't list the hostname www.shop.example."
acc=$(kubectl -n shop get httproute www -o jsonpath='{.status.parents[0].conditions[?(@.type=="Accepted")].status}')
[ "$acc" = True ] || fail "The shop Gateway hasn't accepted the www route. kubectl -n shop describe httproute www"
serves www.shop.example / storefront || fail "www.shop.example doesn't reach the storefront: $(status www.shop.example /)."
echo "✓ www.shop.example reaches the storefront through your Gateway and HTTPRoute."
