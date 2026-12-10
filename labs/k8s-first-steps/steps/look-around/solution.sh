set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl get nodes -o jsonpath="{.items[0].metadata.name}" > notes/node.txt
kubectl get pods -n kube-system --no-headers | wc -l | tr -d " " > notes/system-pods.txt
