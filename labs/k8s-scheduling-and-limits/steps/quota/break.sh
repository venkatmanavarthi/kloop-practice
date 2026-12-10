set -e
cd "$LAB_DIR"
cat > k8s/quota.yaml <<'EOF'
# The shop team's share of the cluster.
apiVersion: v1
kind: ResourceQuota
metadata:
  name: shop-quota
  namespace: shop
spec:
  hard:
    requests.cpu: "1"
    requests.memory: 1Gi
    limits.memory: 2Gi
EOF
kubectl apply -f k8s/quota.yaml >/dev/null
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
      containers:
        - name: report
          image: busybox:1.36-musl
          command: ["sh", "-c", "echo report: ready && exec sleep infinity"]
EOF
kubectl apply -f k8s/report.yaml >/dev/null
