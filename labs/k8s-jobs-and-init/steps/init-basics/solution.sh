set -e
cd "$LAB_DIR"
cat > k8s/with-init.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: with-init, namespace: shop}
spec:
  volumes:
    - {name: shared, emptyDir: {}}
  initContainers:
    - name: prepare
      image: busybox:1.36-musl
      command: ["sh", "-c", "echo prepared-by-init > /work/ready.txt"]
      volumeMounts: [{name: shared, mountPath: /work}]
  containers:
    - name: main
      image: busybox:1.36-musl
      command: ["sh", "-c", "cat /work/ready.txt; sleep 3600"]
      volumeMounts: [{name: shared, mountPath: /work}]
EOF
kubectl apply -f k8s/with-init.yaml >/dev/null
kubectl -n shop wait --for=condition=Ready pod/with-init --timeout=60s >/dev/null
