# Stuck on pods that were already down

The ledger runs three replicas (`k8s/ledger.yaml`). Two of them have been failing their readiness
probe since a bad config push, and the ledger team is on it. Meanwhile the node drain is stuck
again, on the **broken** ledger pods.

A PDB counts only **healthy** (Ready) pods. With two of three unready, the budget is already spent:
`maxUnavailable: 1` is exceeded before anyone evicts anything. By default
(`unhealthyPodEvictionPolicy: IfHealthyBudget`), even the unready pods may then be evicted only once
the application is back within budget, which a broken app may never be. Evicting a pod that isn't
serving anyway can't hurt the app, and might even help it.

    spec:
      unhealthyPodEvictionPolicy: AlwaysAllow    # unready pods may always be evicted

## Your task

Let a drain evict the broken ledger pods, while the budget still protects the healthy one.
