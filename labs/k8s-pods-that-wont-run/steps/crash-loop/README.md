# CrashLoopBackOff

The API was "cleaned up" and now its pod is in `CrashLoopBackOff`: it starts, dies, and Kubernetes restarts it with a growing delay.

Here the container does start, so it **has** logs. `kubectl logs` shows the current attempt, and `kubectl logs --previous` shows the one that just crashed.

## Your task

1. `kubectl -n shop get pods -l app=api` and watch the RESTARTS column.
2. Read the logs of the crashed container. What does the process need that it doesn't get?
3. Trace that value from the Deployment to the ConfigMap in `k8s/api.yaml`, fix it, and apply. The API should answer with the greeting from the ConfigMap.
