set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl -n shop create secret generic demo-login --from-literal=user=demo --from-literal=password=not-a-real-pass-31 --dry-run=client -o yaml | kubectl apply -f - >/dev/null
