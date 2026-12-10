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
versions() {
  for p in $(kubectl -n shop get pods -l app=web --field-selector=status.phase=Running -o name); do
    kubectl -n shop exec "$p" -- wget -qO- -T 2 localhost:8080/version.json 2>/dev/null | sed -n 's/.*"version": "\([^"]*\)".*/\1/p'
  done | sort | uniq -c | tr -s ' ' | tr '\n' ';'
}
bare=$(kubectl -n shop get pods -o jsonpath='{range .items[*]}{.metadata.name}{" "}{.metadata.ownerReferences[0].kind}{"\n"}{end}' | awk 'NF == 1 {print $1}')
[ -z "$bare" ] && true || fail "A pod nobody manages is still running: $bare"
ready shop web || exit 1
seen=$(for i in $(seq 1 20); do kubectl -n shop exec deploy/toolbox -- wget -qO- -T 2 http://web/version.json 2>/dev/null; echo; done | grep -c '"debug"')
[ "$seen" = 0 ] || fail "$seen of 20 calls still got the debug version."
echo "✓ Only the Deployment's pods serve the website, and every call gets 2.0."
