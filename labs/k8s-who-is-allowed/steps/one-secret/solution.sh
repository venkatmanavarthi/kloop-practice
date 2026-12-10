set -e
cd "$LAB_DIR"
cat > k8s/rbac.yaml <<'EOF'
# Who may do what. Apply with: kubectl apply -f k8s/rbac.yaml
---
# CI deploys the shop: it needs to read and update Deployments in the shop namespace.
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: deployer
  namespace: shop
rules:
  - apiGroups: ["apps"]
    resources: ["deployments"]
    verbs: ["get", "list", "watch", "create", "update", "patch"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: ci-deployer
  namespace: shop
subjects:
  - kind: ServiceAccount
    name: ci-deployer
    namespace: shop
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: deployer
---
# The monitoring agent reads pods and nodes, everywhere. Nothing else.
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: monitor-read
rules:
  - apiGroups: [""]
    resources: ["pods", "nodes"]
    verbs: ["get", "list", "watch"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: monitor-read
subjects:
  - kind: ServiceAccount
    name: monitor
    namespace: monitoring
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: monitor-read
---
# The shop developers may read the api's config Secret, and no other.
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: read-api-config
  namespace: shop
rules:
  - apiGroups: [""]
    resources: ["secrets"]
    resourceNames: ["api-config"]
    verbs: ["get"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: shop-devs-read-api-config
  namespace: shop
subjects:
  - kind: Group
    name: shop-devs
    apiGroup: rbac.authorization.k8s.io
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: read-api-config
EOF
kubectl apply -f k8s/rbac.yaml >/dev/null
