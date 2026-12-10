set -e
cd "$LAB_DIR"
helm upgrade shop charts/shop -n shop -f values-prod.yaml >/dev/null
kubectl -n shop rollout status deploy/shop-web --timeout=120s >/dev/null
