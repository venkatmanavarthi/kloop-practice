cd "$LAB_DIR"
# Waits up to 60s for a Deployment to be fully rolled out, but fails at once, with the reason,
# when its pods are stuck in a state that won't fix itself.
ready() {
  dep=$1; i=0
  while [ $i -lt 30 ]; do
    if kubectl -n shop rollout status deploy/"$dep" --timeout=1s >/dev/null 2>&1; then return 0; fi
    stuck=$(kubectl -n shop get pods -l app="$dep" -o jsonpath='{range .items[*]}{.metadata.name}{" "}{.status.containerStatuses[0].state.waiting.reason}{" "}{.status.conditions[?(@.type=="PodScheduled")].reason}{"\n"}{end}' 2>/dev/null \
      | grep -E 'ImagePullBackOff|ErrImagePull|InvalidImageName|CrashLoopBackOff|CreateContainerConfigError|Unschedulable' | head -1)
    if [ -n "$stuck" ] && [ $i -ge 3 ]; then
      echo "✗ deploy/$dep isn't ready: pod $stuck"
      return 1
    fi
    # Running but never Ready: a readiness probe is failing.
    unready=$(kubectl -n shop get pods -l app="$dep" -o jsonpath='{range .items[*]}{.status.phase}{" "}{.status.containerStatuses[0].ready}{"\n"}{end}' 2>/dev/null | grep -c '^Running false')
    if [ "$unready" -gt 0 ] && [ $i -ge 10 ]; then
      echo "✗ deploy/$dep isn't ready: $unready pod(s) are Running but not Ready."
      return 1
    fi
    i=$((i + 1)); sleep 2
  done
  echo "✗ deploy/$dep didn't become ready within a minute:"
  kubectl -n shop get pods -l app="$dep" --no-headers 2>&1 | head -5
  return 1
}
ready api || exit 1
sleep 2
out=$(kubectl -n shop exec deploy/api -- wget -qO- -T 3 http://localhost:8080 2>&1)
if [ "$out" != "Welcome to the shop" ]; then
  echo "✗ The API is up, but answers \"$out\" instead of the greeting from the ConfigMap."
  exit 1
fi
echo "✓ The API reads its greeting from the ConfigMap and stays up."
