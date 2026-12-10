# Running, but nobody can reach it

`./run.sh` starts the shop's web container, and `docker ps` shows it running. But `wget -qO- localhost:8080/` gets `Connection refused`.

A container has its own network: a server listening on port 80 **inside** the container isn't reachable from the host until you **publish** the port. `-p 8080:80` means "host port 8080 goes to container port 80".

## Your task

1. `./run.sh`, then `docker ps`. Look at the PORTS column.
2. `docker logs web`: which port does the server listen on, inside the container?
3. Change `run.sh` so `localhost:8080` reaches the web server. Run it again.
