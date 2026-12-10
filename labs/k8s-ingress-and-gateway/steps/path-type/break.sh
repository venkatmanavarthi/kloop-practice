set -e
cd "$LAB_DIR"
cat > k8s/ingress.yaml <<'YAML'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: shop
  namespace: shop
spec:
  rules:
    - host: shop.example
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service: {name: web, port: {number: 80}}
          # The storefront calls its API on the same host.
          - path: /api
            pathType: Exact
            backend:
              service: {name: api, port: {number: 80}}
YAML
kubectl apply -f k8s/ingress.yaml >/dev/null
