set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl -n shop create serviceaccount reader --dry-run=client -o yaml | kubectl apply -f - >/dev/null
kubectl -n shop create role pod-reader --verb=get,list,watch --resource=pods --dry-run=client -o yaml | kubectl apply -f - >/dev/null
kubectl -n shop create rolebinding reader-reads-pods --role=pod-reader --serviceaccount=shop:reader --dry-run=client -o yaml | kubectl apply -f - >/dev/null
