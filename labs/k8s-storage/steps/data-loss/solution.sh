set -e
cd "$LAB_DIR"
cat > k8s/db-pvc.yaml <<'EOF'
# Storage for the database.
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: db-data
  namespace: shop
spec:
  storageClassName: local-path
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 100Mi
EOF
kubectl apply -f k8s/db-pvc.yaml >/dev/null
cat > k8s/db.yaml <<'EOF'
# The orders database. It keeps its data in /data.
apiVersion: apps/v1
kind: Deployment
metadata:
  name: db
  namespace: shop
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector:
    matchLabels: {app: db}
  template:
    metadata:
      labels: {app: db}
    spec:
      containers:
        - name: db
          image: busybox:1.36-musl
          command: ["sh", "-c", "mkdir -p /data && touch /data/orders.db && echo db: $(wc -l < /data/orders.db) orders on disk && trap 'exit 0' TERM && httpd -f -p 5432 -h /data & wait"]
          ports:
            - containerPort: 5432
          readinessProbe:
            exec: {command: ["test", "-f", "/data/orders.db"]}
            periodSeconds: 2
          volumeMounts:
            - {name: data, mountPath: /data}
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
      volumes:
        - name: data
          persistentVolumeClaim: {claimName: db-data}
---
apiVersion: v1
kind: Service
metadata:
  name: db
  namespace: shop
spec:
  selector: {app: db}
  ports:
    - port: 5432
EOF
kubectl apply -f k8s/db.yaml >/dev/null
kubectl -n shop rollout status deploy/db --timeout=120s >/dev/null
