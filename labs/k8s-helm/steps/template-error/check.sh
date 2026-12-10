cd "$LAB_DIR"
export KUBECONFIG=/etc/rancher/k3s/k3s.yaml
fail() { echo "✗ $1"; exit 1; }
# release FIELD: the shop release's latest revision: revision, status or chart (shop-x.y.z).
release() { helm -n shop history shop --max 1 -o yaml 2>/dev/null | awk -v k="$1:" '$1 == k || $2 == k { print $NF }'; }
deployed() { [ "$(release status)" = deployed ] || fail "The shop release isn't deployed: $(release status). helm -n shop history shop"; }
rolled() { kubectl -n shop rollout status deploy/shop-web --timeout=90s >/dev/null 2>&1 || fail "shop-web isn't fully rolled out: $(kubectl -n shop get pods --no-headers | awk '{print $1, $3}' | tr '\n' ' ')"; }
live() { kubectl -n shop get deploy shop-web -o jsonpath="$1"; }
# managed: the live Deployment matches what Helm applied (no kubectl edits on the side).
managed() {
  want=$(helm -n shop get manifest shop | awk '/^kind: Deployment/{d=1} d && /^  replicas:/{print $2; exit}')
  [ "$(live '{.spec.replicas}')" = "$want" ] || fail "shop-web runs $(live '{.spec.replicas}') replicas, but the release says $want. Change it through Helm."
}
helm template shop charts/shop -f values-prod.yaml >/dev/null 2>&1 || fail "The chart still doesn't render: $(helm template shop charts/shop -f values-prod.yaml 2>&1 | tail -1)"
grep -q 'toYaml .Values.resources' charts/shop/templates/deployment.yaml || fail "The chart no longer sets resources from .Values.resources. Fix the template rather than remove it."
deployed
[ "$(release chart)" = shop-1.1.0 ] || fail "The release runs chart $(release chart). Upgrade it to 1.1.0."
helm -n shop get values shop | grep -q '^replicaCount: 3' || fail "The upgrade dropped production's values again."
rolled
managed
[ "$(live '{.spec.template.spec.containers[0].resources.limits.memory}')" = 32Mi ] || fail "shop-web's container has no 32Mi memory limit from the chart."
echo "✓ Chart 1.1.0 renders, and the shop runs it with its resource limits."
