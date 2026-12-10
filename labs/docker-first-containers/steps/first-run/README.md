# Your first container

An **image** is a packaged filesystem plus a command to run. A **container** is a running copy of an image: its own processes, files and network, isolated from your machine and from other containers. You can run many containers from one image.

Try these, one at a time:

    docker run --rm busybox:1.36 echo "hello from a container"     # runs, prints, exits, is removed (--rm)
    docker run -d --name hello busybox:1.36 sleep 3600             # -d: keep running in the background
    docker ps                                                        # running containers
    docker exec hello ls /                                           # run a command inside it
    docker exec -it hello sh                                         # a shell inside it (type exit to leave)

## Your task

Leave a container called `hello` running in the background.
