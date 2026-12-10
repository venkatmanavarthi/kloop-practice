# Draining a node without an outage

This cluster has one node, so pods evicted from it have nowhere to go until it's uncordoned.
That makes every drain here a small outage, and makes it easy to see what a budget allows.

    kubectl get nodes                                # SchedulingDisabled = cordoned
    kubectl -n shop get pods -o wide
    kubectl -n shop get pdb                          # ALLOWED DISRUPTIONS
    kubectl -n shop describe pdb <name>              # what it selects, and how many are healthy
    kubectl drain <node> --ignore-daemonsets --delete-emptydir-data --timeout=30s
    kubectl uncordon <node>

Leave the node uncordoned when you finish each step.
