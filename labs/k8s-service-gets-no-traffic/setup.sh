set -e
cd "$LAB_DIR"
crictl pull docker.io/library/busybox:1.36-musl >/dev/null
kubectl apply -f k8s/00-namespaces.yaml >/dev/null
kubectl apply -f k8s/ >/dev/null
kubectl -n catalog rollout status deploy/catalog --timeout=180s >/dev/null
kubectl -n web rollout status deploy/frontend --timeout=180s >/dev/null
kubectl -n tools rollout status deploy/debug --timeout=180s >/dev/null
