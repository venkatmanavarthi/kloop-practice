# The admin pages, open to everyone

Rule 4: admin interfaces are reachable from the host only. The admin pages on port 9000 (refunds, customer exports) are published with `-p 9000:9000`.

`-p 9000:9000` publishes the port on **every** network interface of the host, so anyone who can reach the host's address can reach it. `-p 127.0.0.1:9000:9000` publishes it only on the host's loopback interface. Docker's own iptables rules bypass most host firewalls, so the bind address is what really decides it.

## Your task

1. `wget -qO- 127.0.0.1:9000/` works. So does `wget -qO- $(hostname -i):9000/`, which is how the network sees this host.
2. Publish the admin port on the host's loopback only.
3. The shop on 8080 must stay reachable from the network.

Test with `127.0.0.1:9000`, not `localhost:9000`: `localhost` can resolve to the IPv6 loopback `::1` first, and a port published on `127.0.0.1` isn't listening there.
