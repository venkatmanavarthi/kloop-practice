set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl get nodes -o jsonpath="{.items[0].status.allocatable.memory}" > notes/allocatable-memory.txt
