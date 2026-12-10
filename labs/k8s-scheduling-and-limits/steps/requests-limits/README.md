# Requests and limits

**Requests** are what the scheduler reserves for a container; **limits** are the most it may use. Over its memory limit, a container is killed (`OOMKilled`); over its CPU limit, it's slowed down. Together they set the pod's **QoS class**: `Guaranteed` (requests = limits), `Burstable` (some requests), `BestEffort` (none: first to be evicted when the node runs short).

    resources:
      requests: {cpu: 50m, memory: 32Mi}
      limits: {cpu: 200m, memory: 64Mi}

    kubectl -n shop get pod <name> -o jsonpath='{.status.qosClass}'

## Your task

Create a pod `sized` in `shop` whose QoS class is `Guaranteed`.
