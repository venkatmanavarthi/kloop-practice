# Two databases, two disks

The database is getting a replica: two instances, each with **its own** disk, and each reachable at a **stable name**, so the replica can always find the primary at `db-0.db`.

A Deployment can't do that: its pods have random names and share the same volumes. A **StatefulSet** gives its pods ordered, stable names (`db-0`, `db-1`), and its `volumeClaimTemplates` create one PVC per pod, which follows that pod across restarts. A **headless Service** (`clusterIP: None`) gives each pod a DNS name: `<pod>.<service>.<namespace>.svc.cluster.local`.

## Your task

1. Replace the db Deployment with a StatefulSet named `db`: 2 replicas, a volume claim template mounted at `/data`.
2. Make the `db` Service headless. A Service's `clusterIP` can't be changed in place.
3. `kubectl -n shop exec deploy/toolbox -- nslookup db-0.db.shop.svc.cluster.local` must answer with db-0's address.
