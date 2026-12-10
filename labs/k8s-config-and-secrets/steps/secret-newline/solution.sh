set -e
cd "$LAB_DIR"
cat > k8s/secret.yaml <<'EOF'
# The database password, base64-encoded as Secrets require.
apiVersion: v1
kind: Secret
metadata:
  name: db
  namespace: shop
data:
  password: cGctOXhUNGs=
EOF
kubectl apply -f k8s/secret.yaml >/dev/null
sleep 1
kubectl -n shop rollout restart deploy/api >/dev/null
kubectl -n shop rollout status deploy/api --timeout=120s >/dev/null
