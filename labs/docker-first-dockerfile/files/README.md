# Your first Dockerfile

A `Dockerfile` is the recipe for an image: start from a base image, copy files in, say what to run.

    ./build.sh             # docker build: Dockerfile → image
    ./run.sh               # docker run: image → container, published on port 8080
    docker images shop     # the images and their tags
    docker ps -a           # containers, and whether they're still running
    docker logs shop
    wget -qO- localhost:8080/
