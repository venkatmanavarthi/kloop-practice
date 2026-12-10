# Labels and taints on nodes

Pods choose nodes with **nodeSelector** or **affinity**, which match node **labels**. Nodes push pods away with **taints**: a pod is only scheduled on a tainted node if it has a matching **toleration**.

    kubectl get nodes --show-labels
    kubectl label node <node> disktype=ssd                 # add a label (append - to remove: disktype-)
    kubectl describe node | grep -i taints
    kubectl taint node <node> dedicated=batch:NoSchedule   # and dedicated- removes it

## Your task

Label the node `lab-zone=practice`, and write the node's current taints (or `none`) into `notes/taints.txt`.
