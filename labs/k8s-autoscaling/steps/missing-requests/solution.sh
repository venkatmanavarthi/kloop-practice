set -e
cd "$LAB_DIR"
sed -i 's|          command: \["sh", "-c", "mkdir -p /www \&\& echo search|          resources:\n            requests: {cpu: 50m, memory: 16Mi}\n&|' k8s/search.yaml
kubectl apply -f k8s/search.yaml >/dev/null
kubectl -n shop rollout status deploy/search --timeout=120s >/dev/null
