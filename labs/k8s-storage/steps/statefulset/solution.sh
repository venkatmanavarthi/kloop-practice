set -e
cd "$LAB_DIR"
kubectl -n shop delete deploy db --wait=true >/dev/null
kubectl -n shop delete svc db --wait=true >/dev/null
rm -f k8s/db-pvc.yaml
cat > k8s/db.yaml <<'EOF'
# The orders database: two replicas, each with its own volume and a stable name.
apiVersion: v1
kind: Service
metadata:
  name: db
  namespace: shop
spec:
  clusterIP: None
  selector: {app: db}
  ports:
    - port: 5432
---
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: db
  namespace: shop
spec:
  serviceName: db
  replicas: 2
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
  volumeClaimTemplates:
    - metadata:
        name: data
      spec:
        storageClassName: local-path
        accessModes: ["ReadWriteOnce"]
        resources:
          requests:
            storage: 100Mi
EOF
kubectl apply -f k8s/db.yaml >/dev/null
kubectl -n shop rollout status statefulset/db --timeout=180s >/dev/null
