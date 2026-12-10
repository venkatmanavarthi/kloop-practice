# Where logs live

`docker logs` reads what the container printed, which Docker stores with a **log driver**. The default, `json-file`, keeps it in a file on the host, one per container. `docker logs --tail`, `--since` and `-f` read it in parts.

    docker logs --tail 5 worker
    docker logs --since 10s -f worker            # follow live (Ctrl-C to stop)
    docker inspect -f '{{.HostConfig.LogConfig.Type}}' worker
    docker inspect -f '{{.LogPath}}' worker
    ls -l "$(docker inspect -f '{{.LogPath}}' worker)"

## Your task

Write the path of the `worker` container's log file into `notes/logpath.txt`.
