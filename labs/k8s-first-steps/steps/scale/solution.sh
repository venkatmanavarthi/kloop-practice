set -e
cd "$LAB_DIR"
cat > k8s/web.yaml <<'EOF'
# The shop's website: a Deployment keeps 3 copies running.
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  namespace: shop
spec:
  replicas: 3
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: web
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              mkdir -p /www && echo "{\"version\": \"$VERSION\", \"pod\": \"$(hostname)\"}" > /www/version.json
              trap 'exit 0' TERM
              httpd -f -p 8080 -h /www & wait
          env:
            - {name: VERSION, value: "1.0"}
          ports:
            - containerPort: 8080
          readinessProbe:
            httpGet: {path: /version.json, port: 8080}
            periodSeconds: 2
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/web.yaml >/dev/null
kubectl -n shop rollout status deploy/web --timeout=120s >/dev/null
