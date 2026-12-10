set -e
cd "$LAB_DIR"
kubectl -n shop run web-debug --image=busybox:1.36-musl --labels=app=web --restart=Never --command -- sh -c 'mkdir -p /www && echo "{\"version\": \"debug\"}" > /www/version.json && httpd -f -p 8080 -h /www' >/dev/null 2>&1 || true
kubectl -n shop wait --for=condition=Ready pod/web-debug --timeout=60s >/dev/null
