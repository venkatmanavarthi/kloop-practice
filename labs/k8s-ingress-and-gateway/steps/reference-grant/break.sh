set -e
cd "$LAB_DIR"
cat > k8s/reviews.yaml <<'YAML'
# The reviews team's service. Not yours: don't move it.
apiVersion: v1
kind: Namespace
metadata:
  name: reviews
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: reviews
  namespace: reviews
spec:
  replicas: 1
  selector:
    matchLabels: {app: reviews}
  template:
    metadata:
      labels: {app: reviews}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: reviews
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              mkdir -p /www/reviews && echo "reviews: 4.6 stars from 312 shoppers" > /www/reviews/index.html
              exec httpd -f -p 8080 -h /www
---
apiVersion: v1
kind: Service
metadata:
  name: reviews
  namespace: reviews
spec:
  selector: {app: reviews}
  ports: [{port: 80, targetPort: 8080}]
YAML
kubectl apply -f k8s/reviews.yaml >/dev/null
kubectl -n reviews rollout status deploy/reviews --timeout=120s >/dev/null
# The shop's www route gets a /reviews rule; it now lives in its own file.
cat > k8s/www-route.yaml <<'YAML'
# The storefront's route. /reviews goes to the reviews team's service.
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: www
  namespace: shop
spec:
  parentRefs: [{name: shop}]
  hostnames: ["www.shop.example"]
  rules:
    - matches: [{path: {type: PathPrefix, value: /reviews}}]
      backendRefs: [{name: reviews, namespace: reviews, port: 80}]
    - backendRefs: [{name: web, port: 80}]
YAML
kubectl apply -f k8s/www-route.yaml >/dev/null
