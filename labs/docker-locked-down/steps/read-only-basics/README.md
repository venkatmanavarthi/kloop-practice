# A read-only container

`--read-only` makes a container's whole filesystem read-only: nothing an attacker (or a bug) does can change its programs or drop new ones. Where the app must write, give it a **tmpfs**: an in-memory folder, writable, emptied when the container stops.

    docker run --rm --read-only busybox:1.36 touch /tmp/x                    # Read-only file system
    docker run --rm --read-only --tmpfs /tmp busybox:1.36 touch /tmp/x       # fine

## Your task

Leave a running container called `scratchpad`, with a read-only root and a writable `/work`, that has written `/work/ok`.
