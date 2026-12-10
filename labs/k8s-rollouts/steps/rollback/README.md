# A bad release

Version 1.5.0 just went out (`k8s/api.yaml`). The rollout never finishes. Thanks to your zero-downtime settings, users are still being served by 1.4.0, but nothing can ship until this is sorted out.

A Deployment keeps old **ReplicaSets** as its revision history. `kubectl rollout undo` switches back to the previous revision's pod template. That's a change in the cluster only: the next `kubectl apply -f k8s/api.yaml` would roll the bad version out again, so the file has to match too.

## Your task

1. `kubectl -n shop get pods`, then the new pod's logs. Why won't 1.5.0 start?
2. Roll back to 1.4.0 now: `kubectl -n shop rollout history deploy/api` and `rollout undo`.
3. Make `k8s/api.yaml` say what's actually running, so the next apply doesn't redeploy 1.5.0.
