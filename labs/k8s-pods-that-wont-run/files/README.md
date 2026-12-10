# shop on Kubernetes

The manifests are in `k8s/`. Everything runs in the `shop` namespace.

    kubectl apply -f k8s/
    kubectl -n shop get pods

Your toolbox: `kubectl get`, `describe`, `logs` (add `--previous` for a crashed container),
`get events --sort-by=.lastTimestamp`, and `exec`.
