set -e
cd "$LAB_DIR"
cat >> k8s/pricing.yaml <<'YAML'
---
apiVersion: v1
kind: Service
metadata:
  name: pricing
  namespace: shop
spec:
  selector: {app: pricing}
  ports:
    - port: 80
      targetPort: 80
YAML
kubectl apply -f k8s/pricing.yaml >/dev/null
