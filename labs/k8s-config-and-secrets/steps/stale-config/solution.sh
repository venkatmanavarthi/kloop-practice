set -e
cd "$LAB_DIR"
sleep 1
kubectl -n shop rollout restart deploy/api >/dev/null
kubectl -n shop rollout status deploy/api --timeout=120s >/dev/null
