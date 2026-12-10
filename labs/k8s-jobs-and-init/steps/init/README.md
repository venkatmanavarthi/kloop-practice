# Stuck in Init

The website's new pod never starts. `kubectl get pods` has shown `Init:0/1` for minutes. The database is up and answering.

**Init containers** run, one after another, before a pod's main containers, and each must exit successfully before the next starts. They're for setup and for waiting on dependencies. A wait loop that can never succeed holds the pod in `Init` forever, with no error: from Kubernetes' point of view it's still working.

## Your task

1. `kubectl -n shop get pods`, then read the init container's logs: `kubectl -n shop logs <pod> -c wait-for-db`.
2. `kubectl -n shop get svc`.
3. Fix `k8s/web.yaml` so the website starts as soon as the database answers.
