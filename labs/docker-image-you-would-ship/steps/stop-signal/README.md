# Ten seconds to stop

Every deploy waits ten seconds per container before it's killed. Rolling out 40 replicas takes ages, and requests in flight get cut off rather than finished.

`docker stop` sends `SIGTERM` to the container's **PID 1**, waits (10 seconds by default), then sends `SIGKILL`. The kernel treats PID 1 specially: it gets **no default signal handling**. A signal it hasn't installed a handler for is simply ignored.

## Your task

1. Run the container with `-d`, then time a stop: `time docker stop <name>`.
2. Find out what runs as PID 1: `docker exec <name> ps`.
3. Make the container stop within a couple of seconds, so the web server gets `SIGTERM` and exits cleanly.

The fix belongs in the image, so it works wherever the image runs: no `docker run --init`, no shorter timeout, and no `STOPSIGNAL SIGKILL`. Keep the start log.
