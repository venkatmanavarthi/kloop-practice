set -e
cd "$LAB_DIR"
cat > k8s/web.yaml <<'EOF'
# The website. It must not start before the database answers.
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  namespace: shop
spec:
  replicas: 1
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      terminationGracePeriodSeconds: 1
      initContainers:
        - name: wait-for-db
          image: busybox:1.36-musl
          command: ["sh", "-c", "until wget -q -T 2 -O /dev/null http://db:5432/; do echo waiting for db:5432; sleep 2; done"]
      containers:
        - name: web
          image: busybox:1.36-musl
          command: ["sh", "-c", "echo web: up && exec sleep infinity"]
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/web.yaml >/dev/null
kubectl -n shop rollout status deploy/web --timeout=120s >/dev/null
