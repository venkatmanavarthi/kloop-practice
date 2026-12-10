# Exit code 137

The batch worker keeps dying a few seconds after it starts. Its log just stops. Nothing in the code crashes.

Exit code **137** means 128 + 9: the process got **SIGKILL**. When a container goes over its **memory limit**, the kernel's OOM killer kills a process inside it, with no warning and no chance to clean up. `docker inspect` records it as `State.OOMKilled`.

## Your task

1. `docker ps -a`, `docker logs worker`, then `docker inspect -f '{{.State.OOMKilled}} {{.State.ExitCode}}' worker`.
2. Compare what the worker needs with what it's allowed (`worker/worker.sh`, `run.sh`).
3. Change `run.sh` so the worker keeps running. Keep a memory limit: a container without one can take down the whole host.
