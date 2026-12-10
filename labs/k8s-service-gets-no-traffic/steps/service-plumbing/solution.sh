set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl -n catalog get endpoints catalog -o jsonpath="{.subsets[0].ports[0].port}" > notes/target-port.txt
kubectl -n catalog get endpoints catalog -o jsonpath="{.subsets[*].addresses[*].ip}" | wc -w | tr -d " " > notes/endpoints.txt
