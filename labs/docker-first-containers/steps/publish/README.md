# Publish a port

A container has its own network. A server inside it listening on port 80 is reachable from other containers, but **not** from your machine, until you **publish** the port: `-p 9090:80` means "port 9090 on this machine goes to port 80 in the container".

    docker run -d --name demo -p 9090:80 busybox:1.36 httpd -f -p 80 -h /etc
    docker ps                         # PORTS shows 0.0.0.0:9090->80/tcp
    wget -qO- localhost:9090/hostname # a file the server inside serves (from /etc)
    docker port demo

## Your task

Run a web server container called `demo` and make `localhost:9090/hostname` answer.
