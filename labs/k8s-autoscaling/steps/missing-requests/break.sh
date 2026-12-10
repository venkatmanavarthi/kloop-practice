set -e
cd "$LAB_DIR"
cat > k8s/search.yaml <<'YAML'
# Product search, and its autoscaler (copied from the api's).
apiVersion: apps/v1
kind: Deployment
metadata:
  name: search
  namespace: shop
spec:
  selector:
    matchLabels: {app: search}
  template:
    metadata:
      labels: {app: search}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: search
          image: busybox:1.36-musl
          command: ["sh", "-c", "mkdir -p /www && echo search > /www/index.html && exec httpd -f -p 8080 -h /www"]
---
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: search
  namespace: shop
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: search}
  minReplicas: 1
  maxReplicas: 3
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 60}
YAML
kubectl apply -f k8s/search.yaml >/dev/null
kubectl -n shop rollout status deploy/search --timeout=120s >/dev/null
