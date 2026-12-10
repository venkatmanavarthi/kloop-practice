set -e
cd "$LAB_DIR"
pull() { for i in 1 2 3 4; do crictl pull "$1" >/dev/null 2>&1 && return 0; sleep 5; done; crictl pull "$1"; }
pull docker.io/library/busybox:1.36-musl
# Helm isn't in the image: take the binary out of the alpine/helm image.
pull docker.io/alpine/helm:3.19.0
mkdir -p /usr/local/bin /usr/local/lib/helm
ctr -n k8s.io run --rm --mount type=bind,src=/usr/local/lib/helm,dst=/out,options=rbind:rw docker.io/alpine/helm:3.19.0 helm-copy cp /usr/bin/helm /out/helm >/dev/null
# k3s keeps its kubeconfig in its own place: point helm at it, whoever runs it.
cat > /usr/local/bin/helm <<'SH'
#!/bin/sh
export KUBECONFIG="${KUBECONFIG:-/etc/rancher/k3s/k3s.yaml}"
exec /usr/local/lib/helm/helm "$@"
SH
chmod +x /usr/local/bin/helm
helm version --short >/dev/null
kubectl create namespace shop >/dev/null
