set -e
node=$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')
kubectl drain "$node" --ignore-daemonsets --delete-emptydir-data --timeout=120s >/dev/null 2>&1
kubectl uncordon "$node" >/dev/null
for d in checkout payments search sessions; do kubectl -n shop rollout status deploy/$d --timeout=120s >/dev/null; done
