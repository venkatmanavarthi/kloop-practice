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
# job_ok NAME: waits up to 60s for a Job to complete; fails at once if it has failed.
job_ok() {
  i=0
  while [ $i -lt 30 ]; do
    [ "$(kubectl -n shop get job "$1" -o jsonpath='{.status.succeeded}' 2>/dev/null)" -ge "${2:-1}" ] 2>/dev/null && return 0
    why=$(kubectl -n shop get job "$1" -o jsonpath='{.status.conditions[?(@.type=="Failed")].reason}' 2>/dev/null)
    if [ -n "$why" ]; then
      echo "✗ Job $1 failed ($why). Its last log line: $(kubectl -n shop logs job/"$1" --tail=1 2>/dev/null)"; return 1
    fi
    i=$((i + 1)); sleep 2
  done
  echo "✗ Job $1 didn't complete within a minute."; return 1
}
i=0
until kubectl -n shop rollout status deploy/web --timeout=1s >/dev/null 2>&1; do
  i=$((i + 1))
  if [ $i -ge 25 ]; then
    p=$(kubectl -n shop get pods -l app=web --sort-by=.metadata.creationTimestamp -o name | tail -n 1)
    fail "deploy/web isn't ready. ${p#pod/}'s init container says: $(kubectl -n shop logs "$p" -c wait-for-db --tail=1 2>&1)"
  fi
  sleep 2
done
kubectl -n shop get deploy web -o jsonpath='{.spec.template.spec.initContainers[0].name}' | grep -q . || fail "The website no longer waits for the database. Keep the init container."
echo "✓ The website waits for the database, then starts."
