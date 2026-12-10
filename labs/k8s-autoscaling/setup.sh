set -e
cd "$LAB_DIR"
for i in 1 2 3 4; do crictl pull docker.io/library/busybox:1.36-musl >/dev/null 2>&1 && break; [ $i = 4 ] && crictl pull docker.io/library/busybox:1.36-musl; sleep 5; done
kubectl apply -f k8s/00-namespace.yaml >/dev/null
kubectl apply -f k8s/ >/dev/null
kubectl -n shop rollout status deploy/api --timeout=180s >/dev/null
kubectl -n shop rollout status deploy/loadgen --timeout=180s >/dev/null
