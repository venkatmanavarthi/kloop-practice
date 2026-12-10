# The autoscaler stopped scaling

After a memory scare, someone added a second autoscaler so the api would also scale on memory
(`k8s/api-memory-hpa.yaml`). Since then the api hasn't scaled at all, up or down.

Each HPA sets the replica count on its own, with no knowledge of the others. Two HPAs on one
Deployment would overwrite each other every 15 seconds, so the controller refuses: both stop.

One HPA can take several metrics. It computes a desired count for each and uses the **largest**.

## Your task

1. `kubectl -n shop describe hpa api`: read ScalingActive.
2. Get the api autoscaling again, on CPU (as before) **and** memory (as the second HPA wanted).
