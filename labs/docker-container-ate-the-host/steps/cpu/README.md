# Slow, but not busy

`/cgi-bin/report` takes seconds to answer. `top` on the host shows the CPU almost idle, so it can't be load.

`--cpus 0.5` doesn't pin a container to half a CPU. It gives the container's cgroup a **quota** of CPU time per 100 ms period. Once the quota is used up, every process in the container is **throttled**: paused until the next period, however idle the host is.

## Your task

1. `time wget -qO- localhost:8080/cgi-bin/report`.
2. `docker stats --no-stream api` while a request runs, and `docker inspect -f '{{.HostConfig.NanoCpus}}' api`. `docker exec api cat /sys/fs/cgroup/cpu.stat` shows how often it was throttled (`nr_throttled`).
3. Fix `run.sh` so a report takes well under a second. Keep a CPU limit.
