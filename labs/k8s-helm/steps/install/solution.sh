set -e
cd "$LAB_DIR"
helm install shop charts/shop -n shop >/dev/null
kubectl -n shop rollout status deploy/shop-web --timeout=120s >/dev/null
