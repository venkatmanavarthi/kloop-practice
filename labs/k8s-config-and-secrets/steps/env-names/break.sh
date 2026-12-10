set -e
cd "$LAB_DIR"
cat > k8s/flags.yaml <<'EOF'
# Feature flags and tuning, loaded into the api's environment.
apiVersion: v1
kind: ConfigMap
metadata:
  name: api-flags
  namespace: shop
data:
  log_level: "debug"
  CACHE_TTL: "30"
EOF
kubectl apply -f k8s/flags.yaml >/dev/null
cat > k8s/api.yaml <<'EOF'
# The api: serves its effective settings on /config.json.
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api
  namespace: shop
spec:
  replicas: 2
  selector:
    matchLabels: {app: api}
  template:
    metadata:
      labels: {app: api}
    spec:
      containers:
        - name: api
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              if [ "$DB_PASSWORD" != "pg-9xT4k" ]; then
                echo "api: password authentication failed (password is ${#DB_PASSWORD} characters)" >&2; exit 1
              fi
              mkdir -p /www
              printf '{"greeting": "%s", "log_level": "%s", "payments": "%s"}\n' "$GREETING" "${LOG_LEVEL:-info}" "${PAYMENTS_KEY:+configured}" > /www/config.json
              echo "api: up, log level ${LOG_LEVEL:-info}"
              trap 'exit 0' TERM
              httpd -f -p 8080 -h /www & wait
          env:
            - name: DB_PASSWORD
              valueFrom:
                secretKeyRef: {name: db, key: password}
            - name: GREETING
              valueFrom:
                configMapKeyRef: {name: api-config, key: GREETING}
            - name: PAYMENTS_KEY
              valueFrom:
                secretKeyRef: {name: payments-key, key: key}
          envFrom:
            - configMapRef: {name: api-flags}
          readinessProbe:
            httpGet: {path: /config.json, port: 8080}
            periodSeconds: 2
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/api.yaml >/dev/null
kubectl -n shop rollout status deploy/api --timeout=120s >/dev/null
