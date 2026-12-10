# The drain that never finishes

The payments team added a PDB to `k8s/budgets.yaml`. Tonight's node drain has been stuck for an
hour, printing the same line over and over:

    error when evicting pods/"payments-..." (will retry after 5s): Cannot evict pod as it would violate the pod's disruption budget.

Try it yourself, with a timeout, then put the node back:

    kubectl drain <node> --ignore-daemonsets --delete-emptydir-data --timeout=30s
    kubectl uncordon <node>

A budget that allows **zero** disruptions with every pod healthy blocks every drain forever: the
node can never be patched without someone deleting the budget by hand, which then protects nothing.

## Your task

Let drains through payments, without ever taking both payments pods at once. Leave the node uncordoned.
