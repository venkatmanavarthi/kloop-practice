# Killed while starting

A hung api pod used to take over a minute to be restarted, so someone tightened the liveness probe to catch hangs within seconds. Since then the api never comes up: its pods restart over and over.

A **liveness probe** answers "is this container broken beyond repair?". When it fails `failureThreshold` times in a row, the kubelet **kills and restarts** the container. A **readiness probe** only takes a pod out of its Services. A container that's still starting fails both, and a tight liveness probe kills it before it ever finishes. A **startupProbe** covers start-up: liveness and readiness checks don't begin until it has succeeded once.

## Your task

1. `kubectl -n shop get pods` and `kubectl -n shop describe pod -l app=api`: which probe is failing, and what does the kubelet do about it?
2. Let the api start, while still restarting a hung pod within a few seconds once it's running.
