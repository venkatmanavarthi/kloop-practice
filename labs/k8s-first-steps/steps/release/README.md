# Release version 2.0

Version 2.0 of the website is approved. Its version is set by the `VERSION` environment variable in `k8s/web.yaml`.

When a Deployment's pod template changes (its image, environment, anything under `template:`), Kubernetes does a **rolling update**: it starts new pods and stops old ones a few at a time, so the site stays up. `kubectl rollout status` follows it.

## Your task

1. See what each pod runs now: `kubectl -n shop exec <pod> -- wget -qO- localhost:8080/version.json`.
2. Release 2.0: change the file, apply it, and follow the rollout.
