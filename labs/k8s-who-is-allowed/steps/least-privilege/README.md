# The monitoring agent is cluster-admin

An audit found that the monitoring agent's ServiceAccount is bound to `cluster-admin`: whoever compromises the agent owns the cluster. The agent only reads pods and nodes, in every namespace.

A **ClusterRole** is like a Role but can cover cluster-wide resources (nodes) and every namespace, granted with a **ClusterRoleBinding**. And `kubectl apply` only creates and updates: **deleting an object from a YAML file doesn't delete it from the cluster**.

## Your task

1. `kubectl get clusterrolebindings -o wide | grep monitor`, and `kubectl auth can-i --list --as=system:serviceaccount:monitoring:monitor`.
2. Give the agent a ClusterRole that can get, list and watch pods and nodes, and nothing else.
3. Make sure the old cluster-admin binding is really gone.
