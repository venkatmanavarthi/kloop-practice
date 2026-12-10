set -e
cd "$LAB_DIR"
kubectl -n shop delete job migrate --ignore-not-found --wait=true >/dev/null
cat > k8s/migrate.yaml <<'EOF'
# Database migrations: run once per release.
apiVersion: batch/v1
kind: Job
metadata:
  name: migrate
  namespace: shop
spec:
  backoffLimit: 2
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: migrate
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              wget -q -T 3 -O /dev/null "http://$DB_HOST:5432/" || { echo "migrate: can't reach $DB_HOST:5432"; exit 1; }
              echo "migrate: applied 3 migrations"
          env:
            - {name: DB_HOST, value: "db-primary"}
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/migrate.yaml >/dev/null
