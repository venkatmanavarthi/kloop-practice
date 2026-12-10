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
deployed
img=$(helm -n shop get manifest shop | awk '/^ *image:/{gsub(/"/, "", $2); print $2; exit}')
[ "$img" = busybox:1.36-musl ] || fail "The current release still uses the image $img."
[ "$(live '{.spec.template.spec.containers[0].image}')" = busybox:1.36-musl ] || fail "shop-web still uses $(live '{.spec.template.spec.containers[0].image}')."
rolled
managed
[ "$(release chart)" = shop-1.1.0 ] || fail "The release runs chart $(release chart); it should still be 1.1.0."
echo "✓ The shop is back on a working release (revision $(release revision))."
