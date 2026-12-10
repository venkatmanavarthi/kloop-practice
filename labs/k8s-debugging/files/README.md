# Debugging pods with no shell

Production images are often built without a shell or tools (distroless, scratch), and some pods
die too fast to look at. `kubectl debug` brings the tools to the pod instead:

    kubectl -n shop debug -it <pod> --image=busybox:1.36-musl --target=<container> --profile=general -- sh   # ephemeral container
    kubectl -n shop debug <pod> --copy-to=<name> --container=<container> -- sleep 1d      # a copy with a new command
    kubectl -n shop get pod <pod> -o jsonpath='{.status.ephemeralContainerStatuses}'
    kubectl -n shop logs <pod> -c <debug-container>

Inside a debug container that targets the app: `ps`, `netstat -tlnp`, `/proc/1/root/` (the app's files),
`/proc/1/environ` (its environment).
