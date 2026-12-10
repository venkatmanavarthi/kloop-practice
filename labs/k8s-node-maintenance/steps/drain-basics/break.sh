set -e
mkdir -p /var/lib/lab
kubectl -n shop get pods -o jsonpath='{range .items[*]}{.metadata.uid}{"\n"}{end}' > /var/lib/lab/pods-before-drain
