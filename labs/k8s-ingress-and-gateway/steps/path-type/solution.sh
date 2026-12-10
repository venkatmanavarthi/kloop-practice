set -e
cd "$LAB_DIR"
sed -i 's/pathType: Exact/pathType: Prefix/' k8s/ingress.yaml
kubectl apply -f k8s/ingress.yaml >/dev/null
