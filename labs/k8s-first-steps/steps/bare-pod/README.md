# The pod nobody manages

Some visitors see a strange version, `debug`. Someone created a pod by hand to test something, gave it the `app: web` label, and forgot about it. The Service sends it a share of the traffic.

Pods created by a Deployment are **managed**: delete one and the Deployment replaces it. A pod created by hand has no owner: nothing restarts it, and nothing removes it. `kubectl get pod <name> -o yaml` shows a managed pod's `ownerReferences`.

## Your task

1. Call the Service a few times from the toolbox and look at `version`.
2. `kubectl get pods -n shop --show-labels`. Which pod doesn't belong?
3. Delete it. Then delete one of the Deployment's pods, and watch what happens.
