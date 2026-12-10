set -e
cd "$LAB_DIR"
cat > k8s/api-ingress.yaml <<'YAML'
# The mobile app's API host. Copied from the old cluster.
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: api
  namespace: shop
spec:
  ingressClassName: nginx
  rules:
    - host: api.shop.example
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service: {name: api, port: {number: 80}}
YAML
kubectl apply -f k8s/api-ingress.yaml >/dev/null
