set -e
cd "$LAB_DIR"
cat > k8s/frontend.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: frontend-config
  namespace: web
data:
  CATALOG_URL: "http://catalog.catalog.svc.cluster.local/items.json"
---
# The storefront: reads the catalog from $CATALOG_URL.
apiVersion: apps/v1
kind: Deployment
metadata:
  name: frontend
  namespace: web
spec:
  replicas: 1
  selector:
    matchLabels: {app: frontend}
  template:
    metadata:
      labels: {app: frontend}
    spec:
      containers:
        - name: frontend
          image: busybox:1.36-musl
          command: ["sh", "-c", "mkdir -p /www && echo storefront > /www/index.html && exec httpd -f -p 8080 -h /www"]
          envFrom:
            - configMapRef:
                name: frontend-config
          resources:
            requests: {cpu: 20m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/frontend.yaml >/dev/null
kubectl -n web rollout restart deploy/frontend >/dev/null
kubectl -n web rollout status deploy/frontend --timeout=120s >/dev/null
