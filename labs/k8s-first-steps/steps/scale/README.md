# Three copies for the sale

The shop is running, but if you type `kubectl get pods` you see nothing. Then, for tomorrow's sale, the website must run **3 copies** instead of 1.

Kubernetes groups things into **namespaces**; `kubectl` looks in `default` unless you pass `-n <namespace>`. A **Deployment** keeps a number of identical pods (`replicas`) running. You change the cluster by changing the YAML and running `kubectl apply -f`, so the files always describe what's running.

## Your task

1. `kubectl get namespaces`, then find the shop's pods.
2. Change `k8s/web.yaml` to run 3 copies, and apply it.
3. Watch them start: `kubectl get pods -n shop -w` (Ctrl-C to stop).
