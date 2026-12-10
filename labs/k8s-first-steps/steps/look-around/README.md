# Look around the cluster

A Kubernetes **cluster** is a set of machines (**nodes**) that run your containers, plus a control plane that decides what runs where. You talk to it with `kubectl`. This lab's cluster has one node.

    kubectl get nodes -o wide
    kubectl describe node                    # capacity, what's running, events
    kubectl get pods -A                      # pods in all namespaces, including the cluster's own
    kubectl get pods -A -o wide              # which node each pod runs on
    kubectl api-resources | head -20         # every kind of object the cluster knows

## Your task

Write the name of the node into `notes/node.txt`, and the number of pods in the `kube-system` namespace into `notes/system-pods.txt`.
