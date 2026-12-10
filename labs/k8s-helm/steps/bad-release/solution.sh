set -e
helm -n shop rollback shop >/dev/null
kubectl -n shop rollout status deploy/shop-web --timeout=120s >/dev/null
