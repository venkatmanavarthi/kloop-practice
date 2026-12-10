# Scheduling and limits

    kubectl -n shop get pods -o wide
    kubectl -n shop describe pod -l app=worker      # Last State, Reason, Exit Code; Events
    kubectl -n shop get events --sort-by=.lastTimestamp | tail
    kubectl -n shop describe resourcequota
    kubectl describe node | grep -A3 -E 'Taints|Labels'
