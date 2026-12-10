cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
# ready NS DEPLOY: waits up to 60s for a Deployment to roll out, but fails at once, with the
# reason, when its pods are stuck in a state that won't fix itself.
ready() {
  ns=$1; dep=$2; i=0
  while [ $i -lt 30 ]; do
    if kubectl -n "$ns" rollout status deploy/"$dep" --timeout=1s >/dev/null 2>&1; then return 0; fi
    pods=$(kubectl -n "$ns" get pods -l app="$dep" -o jsonpath='{range .items[*]}{.metadata.name}{" "}{.status.containerStatuses[0].state.waiting.reason}{" "}{.status.initContainerStatuses[0].state.waiting.reason}{" "}{.status.containerStatuses[0].lastState.terminated.reason}{" "}{.status.conditions[?(@.type=="PodScheduled")].reason}{"\n"}{end}' 2>/dev/null)
    stuck=$(echo "$pods" | grep -E 'ImagePullBackOff|ErrImagePull|InvalidImageName|CrashLoopBackOff|CreateContainerConfigError|OOMKilled|Unschedulable' | head -1)
    if [ -n "$stuck" ] && [ $i -ge 3 ]; then
      echo "✗ deploy/$dep isn't ready: pod $(echo $stuck)"
      return 1
    fi
    if [ -z "$pods" ] && [ $i -ge 5 ]; then
      why=$(kubectl -n "$ns" get events --field-selector reason=FailedCreate -o jsonpath='{.items[-1:].message}' 2>/dev/null)
      echo "✗ deploy/$dep has no pods at all. ${why:+The ReplicaSet says: $why}"
      return 1
    fi
    unready=$(kubectl -n "$ns" get pods -l app="$dep" -o jsonpath='{range .items[*]}{.status.phase}{" "}{.status.containerStatuses[0].ready}{"\n"}{end}' 2>/dev/null | grep -c '^Running false')
    if [ "$unready" -gt 0 ] && [ $i -ge 12 ]; then
      echo "✗ deploy/$dep isn't ready: $unready pod(s) are Running but not Ready."
      return 1
    fi
    i=$((i + 1)); sleep 2
  done
  echo "✗ deploy/$dep didn't become ready within a minute:"
  kubectl -n "$ns" get pods -l app="$dep" --no-headers 2>&1 | head -5
  return 1
}
ready shop worker || exit 1
limit=$(kubectl -n shop get deploy worker -o jsonpath='{.spec.template.spec.containers[0].resources.limits.memory}')
[ -n "$limit" ] || fail "The worker has no memory limit. Keep one."
case "$limit" in *Gi|*G) fail "A ${limit} limit is far more than the worker needs. Stay within 256Mi." ;; esac
n=$(echo "$limit" | tr -dc 0-9); case "$limit" in *Mi|*M) [ "$n" -le 256 ] || fail "A ${limit} limit is far more than the worker needs. Stay within 256Mi." ;; esac
sleep 8
r=$(kubectl -n shop get pods -l app=worker -o jsonpath='{.items[0].status.containerStatuses[0].restartCount}')
[ "$r" = 0 ] || fail "The worker restarted $r times: $(kubectl -n shop get pods -l app=worker -o jsonpath='{.items[0].status.containerStatuses[0].lastState.terminated.reason}')."
kubectl -n shop logs deploy/worker | grep -q done || fail "The worker hasn't finished a batch."
echo "✓ The worker finishes its batches within a $limit limit."
