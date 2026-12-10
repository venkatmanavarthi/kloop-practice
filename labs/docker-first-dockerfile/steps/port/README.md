# Published, but refused

The server now listens on port 8080 "to match the published port". The container runs, but `localhost:8080` is refused.

`-p 8080:80` sends host port 8080 to port **80 inside the container**. What the server listens on inside the container and what's published on the host are separate numbers, and the container side must match the server. `EXPOSE` only documents the port; it doesn't publish anything.

## Your task

1. `./build.sh && ./run.sh`, then `docker logs shop` and `docker port shop`.
2. Make the container's server and `run.sh` agree, so `localhost:8080` answers.
