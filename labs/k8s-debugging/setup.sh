set -e
cd "$LAB_DIR"
pull() { for i in 1 2 3 4; do crictl pull "$1" >/dev/null 2>&1 && return 0; sleep 5; done; crictl pull "$1"; }
pull docker.io/library/busybox:1.36-musl
pull docker.io/traefik/whoami:v1.11
mkdir -p notes
kubectl apply -f k8s/00-namespace.yaml >/dev/null
kubectl apply -f k8s/ >/dev/null
kubectl -n shop rollout status deploy/pricing --timeout=180s >/dev/null
kubectl -n shop rollout status deploy/shopper --timeout=180s >/dev/null
