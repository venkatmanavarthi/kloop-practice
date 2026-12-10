# A shell for a pod that has none

The pricing service runs from an image that holds one binary and nothing else: no shell, no `ls`,
no `cat`. `kubectl exec` can only run programs that are **in** the container, so it can't help.

An **ephemeral container** is a temporary container added to a running pod, from any image you
like. It joins the pod's network, and with `--target` the app container's **process namespace**
too, so it sees the app's processes, and through `/proc/<pid>/root` the app's filesystem.
Reading another process's files takes the `SYS_PTRACE` capability, which `--profile=general`
gives the debug container (the old default profile doesn't). The pod
isn't restarted, and nothing about the app changes. Ephemeral containers can't be removed; they
go when the pod does.

    kubectl -n shop debug -it <pod> --image=busybox:1.36-musl --target=pricing --profile=general -- sh
    / # ps                       # the app is PID 1
    / # ls /proc/1/root/         # its filesystem

## Your task

When pricing starts, it gets a session token in `/run/pricing/token`. Find it, without changing or
restarting the pod, and write it into `notes/token.txt`.
