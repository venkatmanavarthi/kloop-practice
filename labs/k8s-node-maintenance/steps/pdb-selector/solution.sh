set -e
cd "$LAB_DIR"
sed -i 's/{app: search-api}/{app: search}/' k8s/budgets.yaml
kubectl apply -f k8s/budgets.yaml >/dev/null
