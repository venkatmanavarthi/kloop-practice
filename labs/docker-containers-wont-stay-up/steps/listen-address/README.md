# Running, but nobody can connect

`./run.sh` starts both containers, and `docker ps` says they're up, with port 8080 published. Yet:

    wget -qO- localhost:8080/health
    wget: error getting response: Connection reset by peer

`-p 8080:8080` forwards connections to port 8080 on the **container's own network interface**. A server that listens only on `127.0.0.1` inside the container accepts connections from inside the container and nowhere else, so the forwarded traffic has nothing to reach.

## Your task

1. Run `./run.sh` and try the health URL.
2. Check from inside: `docker exec api wget -qO- localhost:8080/health`. What's different?
3. Find out which address the API listens on, and fix `run.sh` so `localhost:8080/health` answers `ok`.
