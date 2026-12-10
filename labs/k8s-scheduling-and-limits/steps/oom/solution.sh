set -e
cd "$LAB_DIR"
cat > k8s/worker.yaml <<'EOF'
# The batch worker: processes 48 MB batches, staged in shared memory.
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
      terminationGracePeriodSeconds: 1
      containers:
        - name: worker
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              n=0
              while :; do
                n=$((n + 1))
                dd if=/dev/zero of=/dev/shm/batch bs=1M count=48 2>/dev/null || exit 1
                rm -f /dev/shm/batch
                echo "worker: batch $n done"
                sleep 2
              done
          resources:
            requests: {cpu: 10m, memory: 128Mi}
            limits: {memory: 128Mi}
EOF
kubectl apply -f k8s/worker.yaml >/dev/null
kubectl -n shop rollout status deploy/worker --timeout=120s >/dev/null
