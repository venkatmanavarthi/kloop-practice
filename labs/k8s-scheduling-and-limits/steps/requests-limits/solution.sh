set -e
cd "$LAB_DIR"
cat > k8s/sized.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: sized, namespace: shop}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: main
      image: busybox:1.36-musl
      command: ["sleep", "3600"]
      resources:
        requests: {cpu: 50m, memory: 32Mi}
        limits: {cpu: 50m, memory: 32Mi}
EOF
kubectl -n shop delete pod sized --ignore-not-found >/dev/null
kubectl apply -f k8s/sized.yaml >/dev/null
