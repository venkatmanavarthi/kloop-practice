set -e
cd "$LAB_DIR"
sed -i 's|items: \[{key: database.conf, path: database.conf}\]|items: [{key: database.conf, path: ledger.conf}]|' k8s/ledger.yaml
kubectl apply -f k8s/ledger.yaml >/dev/null
kubectl -n shop delete pod ledger-debug --ignore-not-found >/dev/null
kubectl -n shop rollout status deploy/ledger --timeout=120s >/dev/null
