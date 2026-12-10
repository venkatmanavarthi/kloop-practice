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
ready shop api || exit 1
period=$(kubectl -n shop get deploy api -o jsonpath='{.spec.template.spec.containers[0].livenessProbe.periodSeconds}')
thr=$(kubectl -n shop get deploy api -o jsonpath='{.spec.template.spec.containers[0].livenessProbe.failureThreshold}')
[ -n "$period" ] || fail "The api has no liveness probe any more. Keep one: it's what restarts a hung pod."
delay=$(kubectl -n shop get deploy api -o jsonpath='{.spec.template.spec.containers[0].livenessProbe.initialDelaySeconds}')
[ $(( period * ${thr:-3} )) -le 10 ] || fail "A hung pod now takes $(( period * ${thr:-3} ))s of failed checks to be restarted. Keep it within 10s."
sleep 6
restarts=$(kubectl -n shop get pods -l app=api -o jsonpath='{range .items[*]}{.status.containerStatuses[0].restartCount}{" "}{end}')
for r in $restarts; do [ "$r" = 0 ] || fail "The api is up, but its pods were restarted ($restarts)."; done
echo "✓ The api starts cleanly, and a hung pod would be restarted within $(( period * ${thr:-3} ))s."
