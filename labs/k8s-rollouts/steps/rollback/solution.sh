set -e
cd "$LAB_DIR"
kubectl -n shop rollout undo deploy/api >/dev/null
kubectl -n shop rollout status deploy/api --timeout=120s >/dev/null
cat > k8s/api.yaml <<'EOF'
# The api. It takes about 8 seconds to start (it warms a cache).
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api
  namespace: shop
spec:
  replicas: 2
  strategy:
    type: RollingUpdate
    rollingUpdate: {maxUnavailable: 0, maxSurge: 1}
  selector:
    matchLabels: {app: api}
  template:
    metadata:
      labels: {app: api}
    spec:
      terminationGracePeriodSeconds: 10
      containers:
        - name: api
          image: busybox:1.36-musl
          command: ["sh", "-c"]
          args:
            - |
              echo "api $VERSION: starting, warming the cache…"
              sleep 8
              case "$VERSION" in 1.5.*)
                if [ -z "$CATALOG_PATH" ]; then echo "api $VERSION: CATALOG_PATH is not set" >&2; exit 1; fi ;;
              esac
              mkdir -p /www && echo ok > /www/healthz
              echo "{\"version\": \"$VERSION\", \"pod\": \"$(hostname)\"}" > /www/version.json
              echo "api $VERSION: ready"
              trap 'exit 0' TERM
              httpd -f -p 8080 -h /www & wait
          env:
            - {name: VERSION, value: "1.4.0"}
          readinessProbe:
            httpGet: {path: /healthz, port: 8080}
            periodSeconds: 2
          # Give the api up to 30s to start, then restart it within a few seconds if it hangs.
          startupProbe:
            httpGet: {path: /healthz, port: 8080}
            periodSeconds: 2
            failureThreshold: 15
          livenessProbe:
            httpGet: {path: /healthz, port: 8080}
            periodSeconds: 2
            failureThreshold: 2
          lifecycle:
            # Keep serving while the Service stops sending new requests here.
            preStop:
              exec: {command: ["sleep", "3"]}
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
---
apiVersion: v1
kind: Service
metadata:
  name: api
  namespace: shop
spec:
  selector: {app: api}
  ports:
    - port: 8080
EOF
