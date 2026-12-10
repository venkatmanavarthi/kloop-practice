# Read-only root

The first rule of the new policy (`POLICY.md`) is a read-only root filesystem. `run.sh` now has `--read-only`, and the shop won't start.

A read-only root means an attacker who gets in can't modify binaries or drop tools on disk. But most apps write *somewhere*: temp files, caches, PID files. A **tmpfs mount** (`--tmpfs /path`) gives a container a writable, in-memory folder that disappears when it stops, without opening up the rest of the filesystem.

## Your task

1. `./run.sh`, then `docker logs shop`.
2. Find every path the app writes to (`app/entrypoint.sh`).
3. Keep `--read-only`, and give the app just those paths.
