set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl -n shop get deploy api -o jsonpath="{.metadata.annotations.deployment\.kubernetes\.io/revision}" > notes/revision.txt
