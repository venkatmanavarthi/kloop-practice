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
EOF
kubectl apply -f k8s/netpol.yaml >/dev/null
sleep 3
