# Who a container runs as

Unless told otherwise, processes in a container run as **root** (uid 0). Root inside a container is limited, but it's still root on files it can reach, and a container escape is far worse as root. `--user` (or `USER` in a Dockerfile) runs as someone else:

    docker run --rm busybox:1.36 id
    docker run --rm --user 65534 busybox:1.36 id     # 65534 is "nobody"
    docker run --rm --user 65534 busybox:1.36 touch /etc/x   # and nobody can't write there

## Your task

Leave a stopped container called `as-nobody` that ran `id` as user 65534.
