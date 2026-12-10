# Capabilities

Linux splits root's power into **capabilities**: `CHOWN` changes file owners, `NET_BIND_SERVICE` binds ports below 1024, `SETUID` switches users, and so on. Docker gives containers about 14 of them by default. `--cap-drop` removes some (or `ALL`), `--cap-add` adds specific ones back.

    docker run --rm busybox:1.36 grep CapEff /proc/self/status                 # the default set, as a bitmask
    docker run --rm --cap-drop ALL busybox:1.36 grep CapEff /proc/self/status  # none
    docker run --rm --cap-drop ALL busybox:1.36 chown nobody /tmp              # Operation not permitted

## Your task

Leave a stopped container called `capcheck` that dropped every capability and printed its `CapEff` line.
