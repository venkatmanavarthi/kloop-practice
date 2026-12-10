# Autoscaling with the HPA

`loadgen` sends the api a steady stream of requests, each of which costs real CPU.
metrics-server measures what every pod uses; the HorizontalPodAutoscaler reads it.

    kubectl -n shop top pods
    kubectl -n shop get hpa -w                      # TARGETS, REPLICAS; Ctrl-C to stop
    kubectl -n shop describe hpa api                # Conditions and Events: why it did what it did
    kubectl -n shop get deploy api
