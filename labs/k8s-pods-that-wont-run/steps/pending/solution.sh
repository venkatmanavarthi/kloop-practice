set -e
cd "$LAB_DIR"
cat > k8s/worker.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: worker
  namespace: shop
spec:
  replicas: 1
  selector:
    matchLabels: {app: worker}
  template:
    metadata:
      labels: {app: worker}
    spec:
      containers:
        - name: worker
          image: busybox:1.36-musl
          command: ["sh", "-c", "while true; do echo processing orders; sleep 30; done"]
          resources:
            requests: {cpu: 50m, memory: 32Mi}
            limits: {memory: 64Mi}
EOF
kubectl apply -f k8s/worker.yaml >/dev/null
kubectl -n shop rollout status deploy/worker --timeout=120s >/dev/null
