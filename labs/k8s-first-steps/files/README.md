# First steps with kubectl

Everything the shop runs is described in `k8s/`. `kubectl apply` makes the cluster match the files.

    kubectl get namespaces
    kubectl get pods -n shop                 # -n picks the namespace
    kubectl get deploy,pods,svc -n shop -o wide
    kubectl describe pod <name> -n shop      # details and events
    kubectl logs <pod> -n shop
    kubectl apply -f k8s/web.yaml            # make the cluster match the file
    kubectl -n shop exec deploy/toolbox -- wget -qO- http://<host>:<port>/version.json
