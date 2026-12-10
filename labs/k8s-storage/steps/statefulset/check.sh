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
kubectl -n shop get deploy db >/dev/null 2>&1 && fail "The db Deployment still exists. Replace it with the StatefulSet."
kubectl -n shop get statefulset db >/dev/null 2>&1 || fail "There's no StatefulSet named db."
i=0; until [ "$(kubectl -n shop get statefulset db -o jsonpath='{.status.readyReplicas}')" = 2 ]; do
  i=$((i + 1))
  if [ $i -ge 45 ]; then echo "✗ The db StatefulSet doesn't have 2 ready replicas:"; kubectl -n shop get pods -l app=db --no-headers | head -3; exit 1; fi
  sleep 2
done
[ "$(kubectl -n shop get svc db -o jsonpath='{.spec.clusterIP}')" = None ] || fail "The db Service isn't headless (clusterIP: None)."
c0=$(kubectl -n shop get pod db-0 -o jsonpath='{.spec.volumes[*].persistentVolumeClaim.claimName}')
c1=$(kubectl -n shop get pod db-1 -o jsonpath='{.spec.volumes[*].persistentVolumeClaim.claimName}')
[ -n "$c0" ] && [ -n "$c1" ] && [ "$c0" != "$c1" ] || fail "db-0 and db-1 don't each have their own PVC (db-0: ${c0:-none}, db-1: ${c1:-none})."
ip0=$(kubectl -n shop get pod db-0 -o jsonpath='{.status.podIP}')
kubectl -n shop exec deploy/toolbox -- nslookup db-0.db.shop.svc.cluster.local 2>/dev/null | grep -q "$ip0" || fail "db-0.db.shop.svc.cluster.local doesn't resolve to db-0 ($ip0)."
marker="primary-$(date +%s)"
kubectl -n shop exec db-0 -- sh -c "echo $marker >> /data/orders.db"
kubectl -n shop delete pod db-0 --wait=true >/dev/null
i=0; until [ "$(kubectl -n shop get pod db-0 -o jsonpath='{.status.containerStatuses[0].ready}' 2>/dev/null)" = true ]; do
  i=$((i + 1)); [ $i -ge 45 ] && fail "db-0 didn't come back after being deleted."; sleep 2
done
kubectl -n shop exec db-0 -- cat /data/orders.db | grep -q "$marker" || fail "db-0 came back without its data."
kubectl -n shop exec db-1 -- cat /data/orders.db | grep -q "$marker" && fail "db-1 sees db-0's data: they share a volume."
echo "✓ db-0 and db-1 each keep their own data and their own name, across restarts."
