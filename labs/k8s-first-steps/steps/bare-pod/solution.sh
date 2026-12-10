set -e
cd "$LAB_DIR"
kubectl -n shop delete pod web-debug --ignore-not-found --wait=true >/dev/null
