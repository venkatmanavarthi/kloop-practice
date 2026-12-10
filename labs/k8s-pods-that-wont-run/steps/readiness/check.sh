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
probe=$(kubectl -n shop get deploy web -o jsonpath='{.spec.template.spec.containers[0].readinessProbe}')
if [ -z "$probe" ]; then echo "✗ deploy/web has no readiness probe any more. Fix it rather than remove it."; exit 1; fi
ready web || exit 1
eps=$(kubectl -n shop get endpoints web -o jsonpath='{.subsets[*].addresses[*].ip}')
if [ -z "$eps" ]; then echo "✗ The web Service still has no endpoints."; exit 1; fi
out=$(kubectl -n shop exec deploy/api -- wget -qO- -T 3 http://web 2>&1)
case "$out" in
  *"Welcome to nginx"*) ;;
  *) echo "✗ From the API pod, http://web doesn't answer: $out"; exit 1 ;;
esac
echo "✓ The web pods pass their readiness probe, and the Service routes to them."
