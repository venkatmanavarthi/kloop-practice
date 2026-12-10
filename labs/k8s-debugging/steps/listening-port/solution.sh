set -e
cd "$LAB_DIR"
sed -i 's/^      targetPort: 80$/      targetPort: 8080/' k8s/pricing.yaml
kubectl apply -f k8s/pricing.yaml >/dev/null
