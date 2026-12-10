set -e
cd "$LAB_DIR"
# Pull the images the lab uses now, so the steps don't wait on downloads.
crictl pull docker.io/library/busybox:1.36-musl >/dev/null
kubectl apply -f k8s/ >/dev/null
kubectl -n shop rollout status deploy/api --timeout=180s >/dev/null
kubectl -n shop rollout status deploy/toolbox --timeout=180s >/dev/null
