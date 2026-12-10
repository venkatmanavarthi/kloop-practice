# EXPOSE and -p

`EXPOSE 80` in a Dockerfile only **documents** the port the server uses. Publishing is done when you run: `-p 8080:80` picks the host port yourself, `-P` publishes every exposed port on a random free host port.

    ./build.sh
    docker run -d --name random-port -P shop:v2
    docker port random-port                 # which host port did it get?
    wget -qO- localhost:<that port>/

## Your task

Leave a container called `random-port` running from `shop:v2`, published with `-P`.
