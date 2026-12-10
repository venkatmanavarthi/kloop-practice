# Every deploy is an outage

Deploys now take the shop down for 10 seconds or more. Someone switched the api to the `Recreate` strategy "so deploys finish faster".

`Recreate` stops every old pod before starting any new one. `RollingUpdate` replaces pods a few at a time: `maxSurge` is how many extra pods may run during the update, `maxUnavailable` how many may be missing. A new pod only gets traffic once its **readiness probe** passes. When a pod is stopped, it's removed from the Service at the same time as it's told to stop, so a **preStop** pause lets it finish what's in flight while traffic moves away.

## Your task

1. Start the traffic loop from `README.md` in one terminal, and `kubectl -n shop rollout restart deploy/api` in another (or watch `kubectl -n shop get pods -w`).
2. Change `k8s/api.yaml` so a deploy never takes the api down.
3. The check redeploys while calling the api five times a second. Not one call may fail.
