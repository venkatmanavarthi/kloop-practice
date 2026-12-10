# ImagePullBackOff

A teammate bumped the web image and went to lunch. The new pods never start. `kubectl -n shop get pods` shows `ErrImagePull`, then `ImagePullBackOff`.

When a pod can't pull its image, the kubelet retries with a growing delay (the *back-off*). The real reason is in the pod's **events**, not in its logs: the container never started, so it has no logs.

## Your task

1. `kubectl -n shop get pods`, then `kubectl -n shop describe pod <a web pod>` and read the Events at the bottom.
2. Find what's wrong with the image reference in `k8s/web.yaml`.
3. Fix it, `kubectl apply -f k8s/web.yaml`, and get `deploy/web` back to all replicas ready.
