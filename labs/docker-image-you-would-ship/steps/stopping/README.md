# How containers stop

`docker stop` sends the container's main process (**PID 1**) a `SIGTERM`, waits 10 seconds, then sends `SIGKILL`. A program as PID 1 gets no default signal handling from the kernel: if it doesn't handle `SIGTERM` itself, it ignores it, and every stop takes the full 10 seconds.

    docker run -d --name sleeper busybox:1.36 sleep 600
    time docker stop sleeper                        # ~10 seconds: sleep ignores SIGTERM as PID 1
    docker run -d --name sleeper-init --init busybox:1.36 sleep 600
    time docker stop sleeper-init                   # instant: --init runs a tiny init as PID 1 that forwards signals

## Your task

Leave a running container called `sleeper-init` that stops instantly, using `--init`.
