set -e
cd "$LAB_DIR"
kubectl -n payments get secret payments-key -o jsonpath='{.data.key}' | base64 -d > /tmp/key
kubectl -n shop create secret generic payments-key --from-file=key=/tmp/key --dry-run=client -o yaml | kubectl apply -f - >/dev/null
rm -f /tmp/key
kubectl -n shop rollout restart deploy/api >/dev/null
kubectl -n shop rollout status deploy/api --timeout=120s >/dev/null
