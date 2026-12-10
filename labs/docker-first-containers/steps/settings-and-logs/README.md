# Settings and logs

Containers are configured with **environment variables**, set with `-e NAME=value`. Whatever a container prints is kept as its **logs**, even after it stops:

    docker run --name greeter -e GREETING=hello busybox:1.36 sh -c 'echo "$GREETING from a container"'
    docker ps -a                      # it ran and exited: Exited (0)
    docker logs greeter
    docker inspect -f '{{.Config.Env}}' greeter

## Your task

Leave a container called `greeter` behind whose logs say its `GREETING`, set with `-e`, to anything you like.
