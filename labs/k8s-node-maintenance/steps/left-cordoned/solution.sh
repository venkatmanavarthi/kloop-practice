set -e
kubectl uncordon "$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')" >/dev/null
kubectl -n shop rollout status deploy/checkout --timeout=120s >/dev/null
