# Your first containers

The `shop-web` image is already built. `./run.sh` starts a container from it.

    docker ps              # running containers
    docker ps -a           # all containers, including stopped ones
    docker logs web        # what the container printed
    docker exec web ls /www          # run a command inside a running container
    docker rm -f web       # stop and remove it
    wget -qO- localhost:8080/        # ask the web server for its home page
