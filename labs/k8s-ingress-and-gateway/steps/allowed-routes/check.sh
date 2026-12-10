cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
# body HOST PATH: the body the edge returns (empty on an error status).
body() { wget -qO- -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>/dev/null; }
# serves HOST PATH TEXT: waits up to 20s for the edge to return TEXT (routes take a moment to load).
serves() { i=0; while [ $i -lt 10 ]; do body "$1" "$2" | grep -q "$3" && return 0; i=$((i + 1)); sleep 2; done; return 1; }
status() { wget -qSO /dev/null -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>&1 | grep -m1 'HTTP/' | sed 's/^ *//'; }
kubectl -n orders get httproute orders >/dev/null 2>&1 || fail "The orders HTTPRoute is gone from the orders namespace. It belongs to the orders team: keep it there."
[ "$(kubectl -n orders get httproute orders -o jsonpath='{.spec.parentRefs[0].name}')" = shop ] || fail "The orders route should still attach to the shop Gateway."
from=$(kubectl -n shop get gateway shop -o jsonpath='{.spec.listeners[*].allowedRoutes.namespaces.from}')
echo "$from" | grep -q All && fail "With from: All, every namespace can attach routes to the shop Gateway. Allow only the namespaces that need it."
i=0; until [ "$(kubectl -n orders get httproute orders -o jsonpath='{.status.parents[0].conditions[?(@.type=="Accepted")].status}')" = True ]; do
  i=$((i + 1)); [ $i -gt 10 ] && fail "The shop Gateway still doesn't accept the orders route: $(kubectl -n orders get httproute orders -o jsonpath='{.status.parents[0].conditions[?(@.type=="Accepted")].reason}')."; sleep 2; done
serves orders.shop.example / 'open orders' || fail "orders.shop.example doesn't reach the orders service: $(status orders.shop.example /)."
serves www.shop.example / storefront || fail "orders works, but www.shop.example no longer does: $(status www.shop.example /). Is the www route still accepted? kubectl -n shop describe httproute www"
echo "✓ The orders team's route is accepted, www still works, and the Gateway admits only the namespaces you chose."
