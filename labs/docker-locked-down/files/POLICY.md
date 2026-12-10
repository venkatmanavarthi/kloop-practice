# Container policy

1. The root filesystem is read-only (`--read-only`). Give the app writable scratch space only where it needs it.
2. Drop every Linux capability (`--cap-drop ALL`) and add back only the ones the app proves it needs. Never `--privileged`.
3. Secrets never go in environment variables: they show up in `docker inspect`, in crash dumps and in child processes. Mount them as files.
4. Admin interfaces are reachable from the host only, never from the network.
