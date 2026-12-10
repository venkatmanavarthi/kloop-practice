set -e
cd "$LAB_DIR"
kubectl -n shop delete job resize --ignore-not-found --wait=true >/dev/null
cat > k8s/resize.yaml <<'EOF'
# Resizes the product images: 6 batches, each takes about 5 seconds.
# It must finish within 20 seconds, before the morning traffic.
apiVersion: batch/v1
kind: Job
metadata:
  name: resize
  namespace: shop
spec:
  completions: 6
  parallelism: 6
  completionMode: Indexed
  activeDeadlineSeconds: 20
  template:
    spec:
      restartPolicy: Never
      terminationGracePeriodSeconds: 1
      containers:
        - name: resize
          image: busybox:1.36-musl
          command: ["sh", "-c", "echo resizing batch $JOB_COMPLETION_INDEX; sleep 5; echo batch $JOB_COMPLETION_INDEX done"]
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/resize.yaml >/dev/null
