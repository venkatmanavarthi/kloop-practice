# Only on SSD nodes

Reports scan big files, so they now carry `nodeSelector: {disktype: ssd}`. The node does have SSDs. The report is Pending again.

A **nodeSelector** schedules a pod only onto nodes that have **all** the given labels. Nothing labels nodes automatically by their hardware: an admin (or a tool) has to. `kubectl get nodes --show-labels` shows what each node has.

## Your task

1. Read the Pending pod's events again.
2. Compare the selector with the node's labels.
3. Get the report running on SSD nodes. Keep the selector.
