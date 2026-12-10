set -e
cd "$LAB_DIR"
sed -i 's/^  minAvailable: 2$/  maxUnavailable: 1/' k8s/budgets.yaml
kubectl apply -f k8s/budgets.yaml >/dev/null
