set -e
cd "$LAB_DIR"
kubectl label ns shop orders gateway-access=shop --overwrite >/dev/null
cat > k8s/gateway.yaml <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata:
  name: shop
  namespace: shop
spec:
  gatewayClassName: traefik
  listeners:
    - name: web
      protocol: HTTP
      port: 8000
      allowedRoutes:
        namespaces:
          from: Selector
          selector:
            matchLabels: {gateway-access: shop}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: www
  namespace: shop
spec:
  parentRefs: [{name: shop}]
  hostnames: ["www.shop.example"]
  rules:
    - backendRefs: [{name: web, port: 80}]
YAML
kubectl apply -f k8s/gateway.yaml >/dev/null
