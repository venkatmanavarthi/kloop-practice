# Names and addresses

Programs turn names into addresses through the resolver: `/etc/nsswitch.conf` says in what order to look; usually `/etc/hosts` first, then DNS servers from `/etc/resolv.conf`. `getent hosts` asks exactly like programs do (`nslookup` and `dig` skip `/etc/hosts`).

    cat /etc/hosts
    cat /etc/resolv.conf
    grep hosts /etc/nsswitch.conf
    getent hosts localhost
    echo '127.0.0.1 inventory.internal' >> /etc/hosts

## Your task

Make `inventory.internal` resolve to `127.0.0.1` on this machine.
