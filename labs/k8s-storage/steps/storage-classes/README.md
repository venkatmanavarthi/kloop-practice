# Storage classes

A **StorageClass** says how volumes are made: which provisioner, and options like `reclaimPolicy` (delete the data with the claim, or keep it) and `volumeBindingMode` (`WaitForFirstConsumer` makes the volume only when a pod is scheduled). A PVC names one in `storageClassName`; with none, it gets the cluster's **default** class.

    kubectl get storageclass                     # (default) marks the default
    kubectl describe storageclass
    kubectl get pv                               # RECLAIM POLICY, STATUS, CLAIM

## Your task

Write the name of the cluster's default StorageClass into `notes/default-class.txt`, and its reclaim policy into `notes/reclaim.txt`.
