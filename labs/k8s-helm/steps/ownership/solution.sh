set -e
cd "$LAB_DIR"
kubectl -n shop label cm shop-flags app.kubernetes.io/managed-by=Helm >/dev/null
kubectl -n shop annotate cm shop-flags meta.helm.sh/release-name=shop meta.helm.sh/release-namespace=shop >/dev/null
helm upgrade shop charts/shop -n shop -f values-prod.yaml >/dev/null
kubectl -n shop rollout status deploy/shop-web --timeout=120s >/dev/null
