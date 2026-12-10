set -e
node=$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')
kubectl cordon "$node" >/dev/null
kubectl -n shop rollout restart deploy/checkout >/dev/null
