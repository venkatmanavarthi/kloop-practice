cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
kubectl -n shop get pod sized >/dev/null 2>&1 || fail "There's no pod called sized in shop."
q=$(kubectl -n shop get pod sized -o jsonpath='{.status.qosClass}')
[ "$q" = Guaranteed ] || fail "sized's QoS class is $q. For Guaranteed, every container needs CPU and memory limits equal to its requests."
echo "✓ sized is Guaranteed: it's the last to be evicted when the node runs short."
