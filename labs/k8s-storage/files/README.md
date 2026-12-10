# The orders database

    kubectl -n shop get pods,pvc,pv
    kubectl get storageclass
    kubectl -n shop describe pvc
    kubectl -n shop exec deploy/db -- sh -c 'echo "order 1" >> /data/orders.db'
    kubectl -n shop exec deploy/db -- cat /data/orders.db
    kubectl -n shop delete pod -l app=db     # what a crash, an eviction or a node drain does
