set -e
cd "$LAB_DIR"
mkdir -p notes
kubectl auth can-i --list -n shop --as=system:serviceaccount:shop:reader | awk '$1 == "pods"' | sed 's/.*\[\([^]]*\)\][[:space:]]*$/\1/' | tr ' ' '\n' | grep . | sort -u | paste -sd, - > notes/reader-verbs.txt
