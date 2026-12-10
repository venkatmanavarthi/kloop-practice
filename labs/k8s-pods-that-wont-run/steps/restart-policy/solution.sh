set -e
cd "$LAB_DIR"
kubectl -n shop delete pod oneshot --ignore-not-found >/dev/null
kubectl -n shop run oneshot --image=busybox:1.36-musl --restart=Never -- echo done >/dev/null
kubectl -n shop wait --for=jsonpath='{.status.phase}'=Succeeded pod/oneshot --timeout=60s >/dev/null
