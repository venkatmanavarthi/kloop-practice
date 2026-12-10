set -e
cd "$LAB_DIR"
kubectl -n shop delete rolebinding,role --all >/dev/null 2>&1 || true
cat > k8s/rbac.yaml <<'EOF'
# Who may do what. Apply with: kubectl apply -f k8s/rbac.yaml
---
# The monitoring agent. (Temporary: give it everything until we know what it needs.)
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: monitor-admin
subjects:
  - kind: ServiceAccount
    name: monitor
    namespace: monitoring
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: cluster-admin
EOF
kubectl apply -f k8s/rbac.yaml >/dev/null
