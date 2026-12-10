cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ "$(kubectl -n shop get pvc notebook -o jsonpath='{.status.phase}' 2>/dev/null)" = Bound ] || fail "There's no Bound PVC called notebook in shop."
kubectl -n shop wait --for=condition=Ready pod/notebook --timeout=60s >/dev/null 2>&1 || fail "There's no running pod called notebook."
kubectl -n shop get pod notebook -o jsonpath='{.spec.volumes[*].persistentVolumeClaim.claimName}' | grep -qw notebook || fail "The notebook pod doesn't mount the notebook PVC."
n=$(kubectl -n shop exec notebook -- wc -l < /dev/null /data/visits.txt 2>/dev/null | awk '{print $1}')
[ "${n:-0}" -ge 2 ] || fail "/data/visits.txt has ${n:-0} visit(s). Delete the pod and create it again: the file should keep the first."
echo "✓ The data outlived the pod: $n visits."
