set -e
cd "$LAB_DIR"
sed -i '/^  replicas: 1$/d' k8s/api.yaml
kubectl apply -f k8s/api.yaml >/dev/null
