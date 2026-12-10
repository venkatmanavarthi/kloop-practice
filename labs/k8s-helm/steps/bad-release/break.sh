set -e
cd "$LAB_DIR"
export KUBECONFIG=/etc/rancher/k3s/k3s.yaml
helm upgrade shop charts/shop -n shop -f values-prod.yaml --set image.tag=1.36-musl-2 >/dev/null
