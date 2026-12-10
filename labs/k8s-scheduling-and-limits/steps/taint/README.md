# Reserved for batch work

The node has been reserved for batch work with a **taint**, `dedicated=batch:NoSchedule`. The report is batch work, but its latest deploy is stuck: the new pod stays Pending.

A taint repels pods: the scheduler won't place a pod on a tainted node unless the pod has a matching **toleration**. `NoSchedule` affects only new pods; pods already on the node stay. A toleration permits a pod onto the node. It doesn't send it there: that's what node selectors and affinity are for.

## Your task

1. `kubectl -n shop describe pod` on the Pending report pod. Read the scheduler's message.
2. `kubectl describe node | grep Taints`.
3. Let the report run on the node. Keep the taint.
