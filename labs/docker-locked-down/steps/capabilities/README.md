# Only the capabilities it needs

Rule 2: `--cap-drop ALL`. Now the shop won't start again.

Root in a container isn't all-powerful: Docker gives it a short list of **capabilities**, slices of root's power like `CHOWN` (change file owners), `SETUID`/`SETGID` (switch user), `NET_BIND_SERVICE` (ports below 1024). An attacker who takes over the process gets whatever the container has. Dropping everything and adding back only what's needed shrinks that to the minimum.

## Your task

1. `./run.sh`, then `docker logs shop`. Each error names an operation that's no longer allowed.
2. Add back one capability at a time until the shop starts.
3. Add nothing it doesn't need. Never `--privileged`.
