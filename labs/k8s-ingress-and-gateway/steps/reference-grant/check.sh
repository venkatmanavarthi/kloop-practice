cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
# body HOST PATH: the body the edge returns (empty on an error status).
body() { wget -qO- -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>/dev/null; }
# serves HOST PATH TEXT: waits up to 20s for the edge to return TEXT (routes take a moment to load).
serves() { i=0; while [ $i -lt 10 ]; do body "$1" "$2" | grep -q "$3" && return 0; i=$((i + 1)); sleep 2; done; return 1; }
status() { wget -qSO /dev/null -T 5 --header "Host: $1" "http://127.0.0.1$2" 2>&1 | grep -m1 'HTTP/' | sed 's/^ *//'; }
kubectl -n reviews get svc reviews >/dev/null 2>&1 || fail "The reviews Service is gone from the reviews namespace."
kubectl -n shop get httproute www -o jsonpath='{range .spec.rules[*].backendRefs[*]}{.namespace}/{.name}{"\n"}{end}' | grep -qx 'reviews/reviews' || fail "The www route no longer sends /reviews to the reviews Service in the reviews namespace."
kubectl -n reviews get referencegrant -o name | grep -q . || fail "There's no ReferenceGrant in the reviews namespace."
i=0; until [ "$(kubectl -n shop get httproute www -o jsonpath='{.status.parents[0].conditions[?(@.type=="ResolvedRefs")].status}')" = True ]; do
  i=$((i + 1)); [ $i -gt 10 ] && fail "The www route's references still aren't resolved: $(kubectl -n shop get httproute www -o jsonpath='{.status.parents[0].conditions[?(@.type=="ResolvedRefs")].reason}')."; sleep 2; done
serves www.shop.example /reviews/ 'stars' || fail "www.shop.example/reviews/ doesn't reach the reviews service: $(status www.shop.example /reviews/)."
serves www.shop.example / storefront || fail "www.shop.example/ no longer shows the storefront."
echo "✓ The reviews namespace grants the shop's routes access, and /reviews works."
