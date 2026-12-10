set -e
cd "$LAB_DIR"
mkdir -p notes /var/lib/lab
kubectl -n shop get pods -l app=pricing -o jsonpath='{.items[0].metadata.uid}' > /var/lib/lab/pricing-uid
