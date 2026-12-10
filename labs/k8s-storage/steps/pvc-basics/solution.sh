set -e
cd "$LAB_DIR"
cat > k8s/notebook.yaml <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: notebook, namespace: shop}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 16Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: notebook, namespace: shop}
spec:
  terminationGracePeriodSeconds: 1
  volumes:
    - name: data
      persistentVolumeClaim: {claimName: notebook}
  containers:
    - name: main
      image: busybox:1.36-musl
      command: ["sh", "-c", "date >> /data/visits.txt; sleep 3600"]
      volumeMounts: [{name: data, mountPath: /data}]
EOF
kubectl apply -f k8s/notebook.yaml >/dev/null
kubectl -n shop wait --for=condition=Ready pod/notebook --timeout=90s >/dev/null
kubectl -n shop delete pod notebook --wait=true >/dev/null
kubectl apply -f k8s/notebook.yaml >/dev/null
kubectl -n shop wait --for=condition=Ready pod/notebook --timeout=90s >/dev/null
