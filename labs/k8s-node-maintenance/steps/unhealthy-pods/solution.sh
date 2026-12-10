set -e
cd "$LAB_DIR"
awk '{print} /^  name: ledger$/{f=1} f && /^spec:$/{print "  unhealthyPodEvictionPolicy: AlwaysAllow"; f=0}' k8s/budgets.yaml > /tmp/budgets && mv /tmp/budgets k8s/budgets.yaml
kubectl apply -f k8s/budgets.yaml >/dev/null
