# The shop's containers

`./run.sh` (re)starts them: `worker` (batch jobs), `api` (serves `/cgi-bin/report` on port 8080).

    docker ps -a                       # what's running, and exit codes
    docker inspect worker              # State (OOMKilled, ExitCode), HostConfig (limits)
    docker stats --no-stream           # CPU and memory use against limits
    docker logs worker
    docker system df                   # disk used by images, containers, volumes, cache
