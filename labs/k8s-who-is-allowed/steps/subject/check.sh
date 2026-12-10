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
can() { kubectl auth can-i "$@" >/dev/null 2>&1; }
if ! out=$(kubectl --as=system:serviceaccount:shop:ci-deployer apply -f k8s/app.yaml 2>&1); then
  echo "✗ CI can't deploy: kubectl apply -f k8s/app.yaml as ci-deployer says:"; echo "$out" | tail -n 2; exit 1
fi
can get secrets -n shop --as=system:serviceaccount:shop:ci-deployer && fail "CI can deploy, but it can also read Secrets. It only needs Deployments."
can create deployments.apps -n kube-system --as=system:serviceaccount:shop:ci-deployer && fail "CI can deploy into kube-system too. Keep it to the shop namespace."
can delete namespaces --as=system:serviceaccount:shop:ci-deployer && fail "CI can delete namespaces. It only needs Deployments in shop."
can '*' '*' -n shop --as=system:serviceaccount:shop:ci-deployer && fail "CI can do anything in shop. It only needs Deployments."
echo "✓ The RoleBinding names the right ServiceAccount, and CI deploys again."
