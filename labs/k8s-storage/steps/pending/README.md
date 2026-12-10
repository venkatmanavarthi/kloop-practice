# Stuck in Pending

The database is moving to faster disks. Someone added a new claim on the `fast-ssd` class and pointed the db at it. The db pod has been `Pending` ever since.

A pod that uses a PVC can't start until the claim is **Bound**. A claim on a StorageClass that doesn't exist waits forever: nothing will ever provision it. And most of a PVC's spec, its class included, **can't be changed** once created. To change it you delete the claim and create a new one, and a claim can't be deleted while a pod still uses it.

## Your task

1. `kubectl -n shop get pods,pvc`, then `kubectl -n shop describe pvc db-data-ssd`.
2. `kubectl get storageclass`. What can this cluster actually provision?
3. Get the db running on a bound claim.
