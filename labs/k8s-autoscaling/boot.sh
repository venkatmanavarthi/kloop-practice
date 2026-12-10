# A single-node Kubernetes (k3s) of the lab's own, inside its container. Runs on every start.
kubectl get --raw=/readyz >/dev/null 2>&1 && exit 0
# cgroup v2: move this container's processes into a child group so k3s can create its own groups.
mkdir -p /sys/fs/cgroup/init
for p in $(cat /sys/fs/cgroup/cgroup.procs); do echo "$p" > /sys/fs/cgroup/init/cgroup.procs 2>/dev/null; done
sed -e 's/ / +/g' -e 's/^/+/' < /sys/fs/cgroup/cgroup.controllers > /sys/fs/cgroup/cgroup.subtree_control 2>/dev/null
(k3s server --disable traefik --write-kubeconfig-mode 644 >/var/log/k3s.log 2>&1 </dev/null &)
i=0
until kubectl get nodes 2>/dev/null | grep -q ' Ready'; do
  i=$((i + 1))
  if [ $i -gt 120 ]; then echo "k3s didn't start:"; tail -n 20 /var/log/k3s.log; exit 1; fi
  sleep 1
done
# After a restart the container may have a new IP; until the node reports it, the API server dials
# the old one and `kubectl exec` and `logs` fail.
ip=$(hostname -i | awk '{print $1}')
i=0
until [ "$(kubectl get nodes -o jsonpath='{.items[0].status.addresses[?(@.type=="InternalIP")].address}' 2>/dev/null)" = "$ip" ]; do
  i=$((i + 1)); [ $i -gt 90 ] && { echo "The node never picked up its address $ip"; exit 1; }; sleep 1
done
# Cluster DNS (CoreDNS) is created a moment after the node is ready: wait for it to serve.
i=0
until kubectl -n kube-system get deploy coredns >/dev/null 2>&1; do
  i=$((i + 1)); [ $i -gt 60 ] && { echo "CoreDNS was never created"; exit 1; }; sleep 1
done
kubectl -n kube-system wait --for=condition=available deploy/coredns --timeout=180s >/dev/null
# kubectl exec and logs go through k3s's agent tunnel, which reconnects a moment after a restart.
i=0
until kubectl -n kube-system logs deploy/coredns --tail=1 >/dev/null 2>&1; do
  i=$((i + 1)); [ $i -gt 60 ] && { echo "kubectl logs and exec aren't working yet"; exit 1; }; sleep 1
done
# Cluster DNS answering through its Service address, as the pods will use it.
i=0
until nslookup kubernetes.default.svc.cluster.local 10.43.0.10 >/dev/null 2>&1; do
  i=$((i + 1)); [ $i -gt 60 ] && { echo "Cluster DNS isn't answering"; exit 1; }; sleep 1
done
# After a restart every pod's containers start again: wait until none is still being created.
i=0
while kubectl get pods -A --no-headers 2>/dev/null | grep -qE 'ContainerCreating|PodInitializing|Init:|Terminating'; do
  i=$((i + 1)); [ $i -gt 90 ] && break; sleep 1
done
# The HPA reads CPU use from metrics-server: wait until it serves numbers for the node.
i=0
until kubectl top nodes >/dev/null 2>&1; do
  i=$((i + 1)); [ $i -gt 120 ] && { echo "metrics-server isn't serving metrics"; exit 1; }; sleep 1
done
