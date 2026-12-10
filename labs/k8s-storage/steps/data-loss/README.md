# Orders vanish on restart

Every time the db pod restarts (a crash, a deploy, a node being drained) the orders are gone.

An **emptyDir** volume lives exactly as long as its pod. When the pod is deleted, so is the data. To outlive the pod, data needs a **PersistentVolumeClaim** (PVC): a request for storage that Kubernetes binds to a real volume (a **PersistentVolume**), and that stays until you delete the claim. A **StorageClass** says how to create volumes on demand; `kubectl get storageclass` lists them.

## Your task

1. Write an order, delete the pod, and look for the order again (see `README.md`).
2. Create a PVC for the database (100Mi is plenty) and mount it at `/data` instead of the emptyDir.
3. An order written before the pod is replaced must still be there after.
