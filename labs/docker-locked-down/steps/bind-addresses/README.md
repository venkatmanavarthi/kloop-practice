# Where a port is published

`-p 9100:80` publishes on **every** network interface of the host. Put an address in front to choose: `-p 127.0.0.1:9100:80` is reachable from the host itself only.

    docker run -d --name local-only -p 127.0.0.1:9100:80 busybox:1.36 httpd -f -p 80 -h /etc
    docker port local-only
    wget -qO- 127.0.0.1:9100/hostname                 # works
    wget -qO- "$(hostname -i):9100/hostname"          # refused: that's how the network sees this host

## Your task

Leave a container called `local-only` serving on port 9100 of `127.0.0.1` only.
