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
ready web frontend || exit 1
url=$(kubectl -n web exec deploy/frontend -- printenv CATALOG_URL 2>&1)
cm=$(kubectl -n web get configmap frontend-config -o jsonpath='{.data.CATALOG_URL}')
if [ "$url" != "$cm" ]; then
  echo "✗ The ConfigMap says $cm, but the running storefront still has CATALOG_URL=$url."
  exit 1
fi
case "$url" in *catalog.catalog*) ;; *) echo "✗ CATALOG_URL=$url. Name the catalog Service together with its namespace."; exit 1 ;; esac
out=$(from_frontend)
case "$out" in
  *espresso*) ;;
  *) echo "✗ The storefront can't read the catalog: $out"; exit 1 ;;
esac
echo "✓ The storefront reaches the catalog in its own namespace, with the URL it really runs with."
