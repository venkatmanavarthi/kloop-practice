# Pending forever

The worker was "tuned for production". Its new pod has been `Pending` for minutes, and no node will take it.

The scheduler places a pod only on a node with enough **unreserved** CPU and memory for the pod's **requests**. Requests are a reservation, not a limit, and a pod that asks for more than any node has never runs.

## Your task

1. `kubectl -n shop describe pod <the pending worker>` and read the scheduler's event.
2. Compare the requests in `k8s/worker.yaml` with what the node can offer: `kubectl describe node` (look at **Allocatable** and **Allocated resources**).
3. Give the worker requests that fit the node and suit a process that mostly sleeps, then apply.
