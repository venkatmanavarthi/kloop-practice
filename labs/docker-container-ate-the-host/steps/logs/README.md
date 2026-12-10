# The disk fills up with logs

A new `ticker` service logs every price tick. Within a day the host's disk fills up, though the ticker writes nothing to disk itself.

By default Docker's `json-file` log driver keeps **every line a container prints**, in one file under `/var/lib/docker/containers/<id>/`, forever. Nothing rotates it. `--log-opt max-size` and `max-file` make Docker rotate and cap it. (In production you'd set them once for every container, in the daemon's `daemon.json`.)

## Your task

1. Find the ticker's log file: `docker inspect -f '{{.LogPath}}' ticker`, and watch it grow with `ls -l`.
2. Cap the ticker's logs at a few MB in `run.sh`. `docker logs ticker` must still work.
