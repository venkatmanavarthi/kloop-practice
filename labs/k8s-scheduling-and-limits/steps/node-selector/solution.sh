set -e
cd "$LAB_DIR"
kubectl label nodes --all disktype=ssd --overwrite >/dev/null
kubectl -n shop rollout status deploy/report --timeout=120s >/dev/null
