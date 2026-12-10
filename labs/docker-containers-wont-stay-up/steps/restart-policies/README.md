# Restart policies

When a container's process exits, Docker can start it again. `--restart` says when: `no` (default), `on-failure[:max]` (only after a non-zero exit, up to `max` times), `unless-stopped` and `always`. `docker inspect` counts the restarts.

    docker run -d --name flaky --restart on-failure:3 busybox:1.36 sh -c 'echo "starting…"; exit 1'
    docker ps -a                                   # Restarting, then Exited
    docker inspect -f '{{.RestartCount}} {{.State.Status}}' flaky
    docker logs flaky                              # one line per attempt

## Your task

Leave a container called `flaky` that fails, was restarted exactly 3 times by Docker, and then gave up.
