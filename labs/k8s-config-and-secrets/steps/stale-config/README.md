# Applied, but nothing changed

Marketing wanted a new greeting. `k8s/config.yaml` now says "Welcome back", `kubectl apply` said `configured`, and the ConfigMap has the new value. The api still greets everyone with the old one.

Environment variables are read **once, when the container starts**. Changing a ConfigMap or Secret doesn't change the environment of pods that are already running. They need to be replaced. (Mounted as a volume, a ConfigMap does update, after a delay, but only if the app re-reads the file.)

## Your task

1. Compare `kubectl -n shop get configmap api-config -o yaml` with what the api serves.
2. Get the running api to use the new greeting, without downtime.
