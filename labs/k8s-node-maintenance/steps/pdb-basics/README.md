# Disruption budgets

A drain evicts pods as fast as it can. With three checkout pods on a node, all three go at once,
and checkout is down until they're back somewhere else.

A **PodDisruptionBudget** (PDB) limits **voluntary** disruptions: evictions, which drain and the
cluster autoscaler use. (A node that crashes isn't voluntary: no budget prevents that.) It selects
pods by label and says either how many must stay up, or how many may be down:

    apiVersion: policy/v1
    kind: PodDisruptionBudget
    metadata: {name: example, namespace: shop}
    spec:
      selector: {matchLabels: {app: some-app}}
      minAvailable: 2          # or: maxUnavailable: 1   (a number or a percentage)

The API server refuses an eviction that would break the budget (`429 Too Many Requests`), and drain
retries until the evicted pods are back and Ready elsewhere. `kubectl get pdb` shows **ALLOWED
DISRUPTIONS**: how many pods may be evicted right now.

## Your task

In `k8s/budgets.yaml`, create a PDB named `checkout` that lets at most **one** checkout pod be
evicted at a time, and apply it.
