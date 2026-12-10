# OOMKilled

To fit more pods on each node, the worker's memory was cut to 32Mi. Since then it restarts every few seconds.

A container's **memory limit** is enforced by the kernel: go over it and the container is killed (**OOMKilled**, exit code 137) and restarted. Its **request** is what the scheduler reserves for it on a node. Set a limit too low and the app dies; leave it unset and one leaky pod can starve its whole node.

## Your task

1. `kubectl -n shop get pods`, then `kubectl -n shop describe pod -l app=worker`. Find **Last State** and its reason.
2. Work out what the worker needs (`k8s/worker.yaml`) and give it a limit that fits, at most 256Mi.
