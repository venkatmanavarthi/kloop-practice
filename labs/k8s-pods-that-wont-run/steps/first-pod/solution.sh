set -e
cd "$LAB_DIR"
cat > k8s/hello-pod.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: hello
  namespace: shop
spec:
  containers:
    - name: main
      image: busybox:1.36-musl
      command: ["sh", "-c", "echo started; sleep 3600"]
EOF
kubectl apply -f k8s/hello-pod.yaml >/dev/null
kubectl -n shop wait --for=condition=Ready pod/hello --timeout=60s >/dev/null
