# One address for three pods

Other parts of the shop need to call the website. Each pod has its own IP (`kubectl get pods -n shop -o wide`), but pods come and go, and their IPs change. Right now `kubectl -n shop exec deploy/toolbox -- wget -qO- http://web/version.json` says `bad address 'web'`.

A **Service** gives a set of pods one stable name and address, and spreads requests across them. It finds its pods by **labels**: its `selector` must match the labels in the pods' template. `port` is what callers use; `targetPort` is the port the pods listen on.

## Your task

1. Find the web pods' labels, and the port they listen on, in `k8s/web.yaml`.
2. Create a Service called `web` in `k8s/web-service.yaml`, so `http://web` (port 80) reaches the web pods. Apply it.
3. Try it from the toolbox pod.
