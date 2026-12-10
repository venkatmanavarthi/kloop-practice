set -e
cd "$LAB_DIR"
cat > k8s/api.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: api-config
  namespace: shop
data:
  greeting: "Welcome to the shop"
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api
  namespace: shop
spec:
  replicas: 1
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
              if [ -z "$GREETING" ]; then echo "fatal: GREETING is not set" >&2; exit 1; fi
              mkdir -p /www && echo "$GREETING" > /www/index.html
              exec httpd -f -p 8080 -h /www
          env:
            - name: GREETING
              valueFrom:
                configMapKeyRef:
                  name: api-config
                  key: greeting
                  optional: true
          ports:
            - containerPort: 8080
          resources:
            requests: {cpu: 20m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/api.yaml >/dev/null
kubectl -n shop rollout status deploy/api --timeout=120s >/dev/null
