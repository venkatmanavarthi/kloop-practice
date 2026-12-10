# Up, down, up, down

A teammate tidied up `run.sh`. Now the API never stays up: `docker ps` shows `Restarting (1)`, and the status changes each time you look.

`--restart unless-stopped` brings a container back whenever its process exits, with growing pauses in between. It hides crashes rather than fixing them. The real answer is in why the process exits.

## Your task

1. Watch it: `docker ps -a`, then `docker inspect -f '{{.RestartCount}}' api`.
2. Read what the process says before it dies: `docker logs api`.
3. Compare where the API looks for its config with where `run.sh` puts it. Fix it so the API stays up and serves the orders.
