set -e
cd "$LAB_DIR"
cat > k8s/budgets.yaml <<'YAML'
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: checkout
  namespace: shop
spec:
  selector:
    matchLabels: {app: checkout}
  maxUnavailable: 1
YAML
kubectl apply -f k8s/budgets.yaml >/dev/null
