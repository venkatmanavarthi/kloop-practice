# Cordon, drain, uncordon

Before a node is patched, rebooted or replaced, its pods should leave **gracefully**:

- `kubectl cordon <node>` marks it unschedulable: no new pods land there; running ones stay.
- `kubectl drain <node>` cordons it, then **evicts** every pod on it, through the Eviction API,
  which respects disruption budgets. Controllers (Deployments, StatefulSets) recreate the pods on
  other nodes.
- `kubectl uncordon <node>` puts it back in service.

Drain is careful by default and refuses to go on when it finds pods it can't move safely:

- DaemonSet pods (they'd be recreated on the same node): `--ignore-daemonsets` skips them;
- pods with `emptyDir` volumes (their data is lost): `--delete-emptydir-data`;
- pods no controller manages (nothing would recreate them): `--force`.

## Your task

Do a maintenance round on the node: drain it, then uncordon it, and wait until the shop is back to
full strength. Every shop pod should be a new one afterwards.
