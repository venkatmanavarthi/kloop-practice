set -e
cd "$LAB_DIR"
kubectl label nodes --all disktype- >/dev/null 2>&1 || true
cat > k8s/report.yaml <<'EOF'
# The nightly report service.
apiVersion: apps/v1
kind: Deployment
metadata:
  name: report
  namespace: shop
spec:
  replicas: 1
  selector:
    matchLabels: {app: report}
  template:
    metadata:
      labels: {app: report}
    spec:
      terminationGracePeriodSeconds: 1
      tolerations:
        - {key: dedicated, operator: Equal, value: batch, effect: NoSchedule}
      # Reports scan big files: run them on SSD nodes only.
      nodeSelector:
        disktype: ssd
      containers:
        - name: report
          image: busybox:1.36-musl
          command: ["sh", "-c", "echo report: ready && exec sleep infinity"]
          resources:
            requests: {cpu: 10m, memory: 16Mi}
            limits: {memory: 32Mi}
EOF
kubectl apply -f k8s/report.yaml >/dev/null
