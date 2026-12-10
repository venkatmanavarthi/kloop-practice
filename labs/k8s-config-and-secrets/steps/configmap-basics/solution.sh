set -e
cd "$LAB_DIR"
kubectl -n shop create configmap greeting --from-literal=message="hello from a ConfigMap" --dry-run=client -o yaml | kubectl apply -f - >/dev/null
cat > k8s/greeter.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: greeter, namespace: shop}
spec:
  containers:
    - name: main
      image: busybox:1.36-musl
      command: ["sh", "-c", "echo \"$MESSAGE\"; sleep 3600"]
      env:
        - name: MESSAGE
          valueFrom:
            configMapKeyRef: {name: greeting, key: message}
EOF
kubectl -n shop delete pod greeter --ignore-not-found >/dev/null
kubectl apply -f k8s/greeter.yaml >/dev/null
kubectl -n shop wait --for=condition=Ready pod/greeter --timeout=60s >/dev/null
