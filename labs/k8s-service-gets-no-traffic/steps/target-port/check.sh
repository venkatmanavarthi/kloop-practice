cd "$LAB_DIR"
# Waits up to 60s for a Deployment to roll out; fails at once on pods stuck in a hopeless state.
ready() {
  ns=$1; dep=$2; i=0
  while [ $i -lt 30 ]; do
    if kubectl -n "$ns" rollout status deploy/"$dep" --timeout=1s >/dev/null 2>&1; then return 0; fi
    stuck=$(kubectl -n "$ns" get pods -l app="$dep" -o jsonpath='{range .items[*]}{.metadata.name}{" "}{.status.containerStatuses[0].state.waiting.reason}{"\n"}{end}' 2>/dev/null \
      | grep -E 'ImagePullBackOff|ErrImagePull|CrashLoopBackOff|CreateContainerConfigError' | head -1)
    if [ -n "$stuck" ] && [ $i -ge 3 ]; then echo "✗ deploy/$dep isn't ready: pod $stuck"; return 1; fi
    i=$((i + 1)); sleep 2
  done
  echo "✗ deploy/$dep in $ns didn't become ready within a minute."
  return 1
}
# What the storefront gets when it calls the catalog, using the URL its pod really has.
from_frontend() {
  kubectl -n web exec deploy/frontend -- sh -c 'wget -qO- -T 3 "$CATALOG_URL"' 2>&1
}
port=$(kubectl -n catalog get svc catalog -o jsonpath='{.spec.ports[0].port}')
if [ "$port" != 80 ]; then echo "✗ The Service listens on port $port. Clients call it on port 80: keep that, and fix where it sends traffic."; exit 1; fi
eps=$(kubectl -n catalog get endpoints catalog -o jsonpath='{.subsets[*].addresses[*].ip}')
if [ -z "$eps" ]; then echo "✗ Service catalog still has no endpoints: it isn't matching any ready pods."; exit 1; fi
out=$(from_frontend)
case "$out" in
  *espresso*) ;;
  *) echo "✗ The storefront can't read the catalog: $out"; exit 1 ;;
esac
echo "✓ port 80 on the Service reaches port 8080 on the pods."
