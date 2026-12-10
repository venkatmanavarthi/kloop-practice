set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl get storageclass -o jsonpath='{range .items[?(@.metadata.annotations.storageclass\.kubernetes\.io/is-default-class=="true")]}{.metadata.name}{end}' > notes/default-class.txt
kubectl get storageclass "$(cat notes/default-class.txt)" -o jsonpath="{.reclaimPolicy}" > notes/reclaim.txt
