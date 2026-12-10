set -e
cd "$LAB_DIR"
# Pull the images the lab uses now, so the steps don't wait on downloads.
for i in 1 2 3 4; do crictl pull docker.io/library/nginx:1.27-alpine >/dev/null 2>&1 && break; [ $i = 4 ] && crictl pull docker.io/library/nginx:1.27-alpine; sleep 5; done
for i in 1 2 3 4; do crictl pull docker.io/library/busybox:1.36-musl >/dev/null 2>&1 && break; [ $i = 4 ] && crictl pull docker.io/library/busybox:1.36-musl; sleep 5; done
kubectl apply -f k8s/ >/dev/null
kubectl -n shop rollout status deploy/web --timeout=180s >/dev/null
kubectl -n shop rollout status deploy/api --timeout=180s >/dev/null
kubectl -n shop rollout status deploy/worker --timeout=180s >/dev/null
