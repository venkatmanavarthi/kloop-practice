set -e
cd "$LAB_DIR"
kubectl -n shop delete svc web --ignore-not-found >/dev/null
rm -f k8s/web-service.yaml
