# Listening sockets

A server **listens** on an address and port. `0.0.0.0` (or `*`) means every network interface; `127.0.0.1` means this machine only: nothing else on the network can connect.

    ss -ltn                       # listening TCP sockets (-p adds the process)
    ss -ltnp | grep 8080
    nc -lk 9000 &                 # a quick listener, on all addresses
    curl -s localhost:8080/
    hostname -I                   # this machine's addresses on the network

## Your task

Start a listener on TCP port 9000, on every address.
