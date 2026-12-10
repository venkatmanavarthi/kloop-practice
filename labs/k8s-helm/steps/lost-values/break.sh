set -e
cd "$LAB_DIR"
export KUBECONFIG=/etc/rancher/k3s/k3s.yaml
helm upgrade shop charts/shop -n shop --set image.tag=1.36-musl >/dev/null
kubectl -n shop rollout status deploy/shop-web --timeout=120s >/dev/null
