cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
kubectl -n shop get pod oneshot >/dev/null 2>&1 || fail "There's no pod called oneshot in shop."
for i in $(seq 1 30); do [ "$(kubectl -n shop get pod oneshot -o jsonpath='{.status.phase}')" = Succeeded ] && break; sleep 2; done
[ "$(kubectl -n shop get pod oneshot -o jsonpath='{.status.phase}')" = Succeeded ] || fail "oneshot is $(kubectl -n shop get pod oneshot -o jsonpath='{.status.phase}'), not Completed. Is its restartPolicy Never or OnFailure?"
kubectl -n shop logs oneshot | grep -q done || fail "oneshot's logs don't say done."
echo "✓ oneshot ran once and finished: Completed."
