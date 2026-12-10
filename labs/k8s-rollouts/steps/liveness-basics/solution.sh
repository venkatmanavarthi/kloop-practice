set -e
cd "$LAB_DIR"
cat > k8s/alive.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: alive, namespace: shop}
spec:
  containers:
    - name: main
      image: busybox:1.36-musl
      command: ["sh", "-c", "touch /tmp/healthy; sleep 8; rm /tmp/healthy; sleep 3600"]
      livenessProbe:
        exec: {command: ["cat", "/tmp/healthy"]}
        periodSeconds: 2
        failureThreshold: 2
EOF
kubectl -n shop delete pod alive --ignore-not-found >/dev/null
kubectl apply -f k8s/alive.yaml >/dev/null
for i in $(seq 1 30); do [ "$(kubectl -n shop get pod alive -o jsonpath='{.status.containerStatuses[0].restartCount}')" -ge 1 ] 2>/dev/null && break; sleep 2; done
