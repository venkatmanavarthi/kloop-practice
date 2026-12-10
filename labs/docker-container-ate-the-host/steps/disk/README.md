# Free space, keep the data

The disk is nearly full again. Months of rebuilds and one-off jobs have left old images, stopped containers and volumes behind. Free the space, but **the `shop-db` volume holds the orders**: the database container was removed for an upgrade and will be re-created on it.

`docker system df` shows what Docker uses and what it could reclaim; `-v` breaks it down. Each `prune` command removes one kind of unused thing. Know what "unused" means before running one: a volume no container is using right now is "unused", even if it's the only copy of your data.

## Your task

1. `docker system df -v`, `docker ps -a`, `docker images`, `docker volume ls`.
2. Remove the stopped containers, the dangling (`<none>`) images, the build cache and the anonymous volumes the jobs left behind.
3. Keep `shop-db` and its data, and keep the running containers running.
