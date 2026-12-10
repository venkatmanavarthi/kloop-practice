set -e
cd "$LAB_DIR"
cat > k8s/ledger.yaml <<'YAML'
# The ledger. ledger-1 and ledger-2 fail readiness since a bad config push; the ledger team is on it.
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ledger
  namespace: shop
spec:
  serviceName: ledger
  replicas: 3
  podManagementPolicy: Parallel
  selector:
    matchLabels: {app: ledger}
  template:
    metadata:
      labels: {app: ledger}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: ledger
          image: busybox:1.36-musl
          command: ["sh", "-c", "echo ledger: up && exec sleep infinity"]
          readinessProbe:
            exec:
              command: ["sh", "-c", "[ \"$(hostname)\" = ledger-0 ]"]
            periodSeconds: 2
          resources:
            requests: {cpu: 10m, memory: 8Mi}
            limits: {memory: 32Mi}
YAML
kubectl apply -f k8s/ledger.yaml >/dev/null
cat >> k8s/budgets.yaml <<'YAML'
---
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: ledger
  namespace: shop
spec:
  selector:
    matchLabels: {app: ledger}
  maxUnavailable: 1
YAML
kubectl apply -f k8s/budgets.yaml >/dev/null
i=0; until [ "$(kubectl -n shop get pods -l app=ledger --field-selector=status.phase=Running -o name | wc -l)" -eq 3 ]; do i=$((i + 1)); [ $i -gt 60 ] && break; sleep 2; done
kubectl -n shop wait --for=condition=ready pod/ledger-0 --timeout=60s >/dev/null
