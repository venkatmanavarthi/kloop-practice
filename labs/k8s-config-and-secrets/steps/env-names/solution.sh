set -e
cd "$LAB_DIR"
cat > k8s/flags.yaml <<'EOF'
# Feature flags and tuning, loaded into the api's environment.
apiVersion: v1
kind: ConfigMap
metadata:
  name: api-flags
  namespace: shop
data:
  LOG_LEVEL: "debug"
  CACHE_TTL: "30"
EOF
kubectl apply -f k8s/flags.yaml >/dev/null
sleep 1
kubectl -n shop rollout restart deploy/api >/dev/null
kubectl -n shop rollout status deploy/api --timeout=120s >/dev/null
