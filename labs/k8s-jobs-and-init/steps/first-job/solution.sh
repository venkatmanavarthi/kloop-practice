set -e
cd "$LAB_DIR"
kubectl -n shop delete job hello-job --ignore-not-found >/dev/null
kubectl -n shop create job hello-job --image=busybox:1.36-musl -- sh -c 'echo "report done"' >/dev/null
kubectl -n shop wait --for=condition=Complete job/hello-job --timeout=60s >/dev/null
