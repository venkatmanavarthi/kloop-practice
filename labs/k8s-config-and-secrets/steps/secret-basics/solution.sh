set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl -n shop get secret demo-login -o jsonpath="{.data.password}" | base64 -d > notes/password.txt
