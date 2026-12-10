set -e
cd "$LAB_DIR"
cat > k8s/orders.yaml <<'YAML'
# The orders team's service, in its own namespace, on the shop's Gateway.
apiVersion: v1
kind: Namespace
metadata:
  name: orders
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: orders
  namespace: orders
spec:
  replicas: 1
  selector:
    matchLabels: {app: orders}
  template:
    metadata:
      labels: {app: orders}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: orders
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              mkdir -p /www && echo "orders: 2 open orders" > /www/index.html
              exec httpd -f -p 8080 -h /www
---
apiVersion: v1
kind: Service
metadata:
  name: orders
  namespace: orders
spec:
  selector: {app: orders}
  ports: [{port: 80, targetPort: 8080}]
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: orders
  namespace: orders
spec:
  parentRefs: [{name: shop, namespace: shop}]
  hostnames: ["orders.shop.example"]
  rules:
    - backendRefs: [{name: orders, port: 80}]
YAML
kubectl apply -f k8s/orders.yaml >/dev/null
kubectl -n orders rollout status deploy/orders --timeout=120s >/dev/null
