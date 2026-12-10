set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl -n shop get endpoints web -o jsonpath="{.subsets[*].addresses[*].ip}" | wc -w | tr -d " " > notes/web-endpoints.txt
