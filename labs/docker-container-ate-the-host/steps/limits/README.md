# Limits and docker stats

By default a container may use all of the host's memory and CPU. `--memory` caps memory (go over it and the kernel kills a process); `--cpus` caps CPU time (go over it and the container is slowed down). `docker stats` shows live use against the limits.

    docker run -d --name limited --restart unless-stopped --memory 64m --cpus 0.5 busybox:1.36 sleep 3600
    docker stats --no-stream
    docker inspect -f '{{.HostConfig.Memory}} {{.HostConfig.NanoCpus}}' limited

## Your task

Leave a running container called `limited` with a 64 MB memory limit and half a CPU.
