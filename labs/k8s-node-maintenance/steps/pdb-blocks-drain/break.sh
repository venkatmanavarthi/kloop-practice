set -e
cd "$LAB_DIR"
cat >> k8s/budgets.yaml <<'YAML'
---
# Payments must never go down.
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: payments
  namespace: shop
spec:
  selector:
    matchLabels: {app: payments}
  minAvailable: 2
YAML
kubectl apply -f k8s/budgets.yaml >/dev/null
