set -e
cd "$LAB_DIR"
cat >> k8s/budgets.yaml <<'YAML'
---
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: search
  namespace: shop
spec:
  selector:
    matchLabels: {app: search-api}
  minAvailable: 2
YAML
kubectl apply -f k8s/budgets.yaml >/dev/null
