set -e
cd "$LAB_DIR"
kubectl apply -f k8s/api.yaml >/dev/null
