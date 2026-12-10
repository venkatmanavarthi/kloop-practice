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
if ! kubectl -n catalog get networkpolicy default-deny-ingress >/dev/null 2>&1; then
  echo "✗ The default-deny-ingress policy is gone. Keep it, and add an allow rule beside it."
  exit 1
fi
sleep 2
out=$(from_frontend)
case "$out" in
  *espresso*) ;;
  *) echo "✗ The storefront can't read the catalog: $out"; exit 1 ;;
esac
if kubectl -n tools exec deploy/debug -- wget -qO- -T 3 http://catalog.catalog.svc.cluster.local/items.json >/dev/null 2>&1; then
  echo "✗ The storefront gets through, but so does the debug pod in tools. Allow only the storefront."
  exit 1
fi
echo "✓ Only the storefront reaches the catalog; everything else is still blocked."
