# Containers talking to containers

`./run.sh` starts two containers, `db` and `api`, on a **user-defined network** called `shop`. On such a network, containers find each other **by name**: Docker runs a small DNS server for it. Containers on different networks can't reach each other at all.

    ./run.sh
    docker network ls
    docker network inspect shop          # which containers are on it, and their addresses
    docker run --rm --network shop busybox:1.36 wget -qO- api:8080/health

## Your task

Leave a stopped container called `probe`, on the `shop` network, that fetched `http://api:8080/health` by name.
