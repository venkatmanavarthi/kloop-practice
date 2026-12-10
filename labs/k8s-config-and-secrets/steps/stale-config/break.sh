set -e
cd "$LAB_DIR"
cat > k8s/config.yaml <<'EOF'
# The api's settings.
apiVersion: v1
kind: ConfigMap
metadata:
  name: api-config
  namespace: shop
data:
  GREETING: "Welcome back to the shop"
EOF
kubectl apply -f k8s/config.yaml >/dev/null
