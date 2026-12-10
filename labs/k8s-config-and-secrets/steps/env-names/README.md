# Debug logging that isn't

To chase a bug, someone added an `api-flags` ConfigMap with `log_level: debug`, loaded it with `envFrom`, and restarted the api. It still logs at `info`.

`envFrom` turns **every key** of a ConfigMap into an environment variable, **with exactly that name**. Environment variable names are case-sensitive, and nothing checks whether the app reads them, so a wrong name fails silently.

## Your task

1. `kubectl -n shop exec deploy/api -- env | sort`. What did the pod get?
2. Find the name the api reads (`k8s/api.yaml`).
3. Fix `k8s/flags.yaml` so the api runs at `debug`.
