set -e
cd "$LAB_DIR"
cat > k8s/catalog.yaml <<'EOF'
# The catalog API: serves /items.json on port 8080.
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalog
  namespace: catalog
spec:
  replicas: 2
  selector:
    matchLabels: {app: catalog}
  template:
    metadata:
      labels: {app: catalog, tier: backend}
    spec:
      containers:
        - name: api
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              mkdir -p /www
              echo '{"items": ["espresso", "flat white", "cortado"]}' > /www/items.json
              exec httpd -f -p 8080 -h /www
          ports:
            - containerPort: 8080
          readinessProbe:
            httpGet: {path: /items.json, port: 8080}
            periodSeconds: 3
          resources:
            requests: {cpu: 20m, memory: 16Mi}
            limits: {memory: 32Mi}
---
apiVersion: v1
kind: Service
metadata:
  name: catalog
  namespace: catalog
spec:
  selector: {app: catalog-api}
  ports:
    - port: 80
      targetPort: 8080
EOF
kubectl apply -f k8s/catalog.yaml >/dev/null
sleep 3
