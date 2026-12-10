set -e
cd "$LAB_DIR"
kubectl -n shop scale deploy db --replicas=0 >/dev/null
kubectl -n shop delete pvc db-data-ssd --wait=true >/dev/null
cat > k8s/db-pvc.yaml <<'EOF'
# Storage for the database.
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: db-data-ssd
  namespace: shop
spec:
  storageClassName: local-path
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 100Mi
EOF
kubectl apply -f k8s/db-pvc.yaml >/dev/null
kubectl apply -f k8s/db.yaml >/dev/null
kubectl -n shop rollout status deploy/db --timeout=120s >/dev/null
