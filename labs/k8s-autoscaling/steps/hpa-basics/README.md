# Scale on CPU

The api gets steady traffic, and its one pod is running flat out: `kubectl -n shop top pods`.

A **HorizontalPodAutoscaler** (HPA) changes a Deployment's replica count to keep a metric near a
target. For CPU, the target is a **utilization**: average use across the pods as a percentage of
their CPU **request**. Every 15 seconds it computes

    desired = ceil(current replicas × current utilization / target utilization)

and clamps it between `minReplicas` and `maxReplicas`.

    apiVersion: autoscaling/v2
    kind: HorizontalPodAutoscaler
    metadata: {name: example, namespace: shop}
    spec:
      scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: some-deployment}
      minReplicas: 1
      maxReplicas: 5
      metrics:
        - type: Resource
          resource:
            name: cpu
            target: {type: Utilization, averageUtilization: 70}

## Your task

In `k8s/api-hpa.yaml`, create an HPA named `api` that scales the api Deployment between 1 and 4
replicas, aiming for 50% CPU. Then watch it work: `kubectl -n shop get hpa -w`.
