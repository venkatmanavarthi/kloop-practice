set -e
cd "$LAB_DIR"
cat > k8s/netpol.yaml <<'EOF'
# Zero trust, said the security review: nothing reaches the catalog unless a policy allows it.
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny-ingress
  namespace: catalog
spec:
  podSelector: {}
  policyTypes: [Ingress]

---
# Only the storefront may call the catalog, and only on the port the API listens on.
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend
  namespace: catalog
spec:
  podSelector:
    matchLabels: {app: catalog}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels: {kubernetes.io/metadata.name: web}
          podSelector:
            matchLabels: {app: frontend}
      ports:
        - port: 8080
EOF
kubectl apply -f k8s/netpol.yaml >/dev/null
sleep 3
