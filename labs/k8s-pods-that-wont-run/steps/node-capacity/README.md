# What the node can hold

Each container can **request** CPU and memory. The scheduler only places a pod on a node with enough unrequested room. It counts **requests**, not what pods actually use. CPU is measured in cores; `250m` is a quarter of one.

    kubectl describe node | grep -A 6 Allocatable          # what pods may request in total
    kubectl describe node | grep -A 10 "Allocated resources" # what's requested already
    kubectl -n shop get pods -o custom-columns=NAME:.metadata.name,CPU:.spec.containers[0].resources.requests.cpu

## Your task

Write the node's **allocatable** memory, as Kubernetes shows it (for example `8012345Ki`), into `notes/allocatable-memory.txt`.
