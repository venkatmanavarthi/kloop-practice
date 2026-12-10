# The shop, on Compose

    docker compose up -d --build     # start everything
    docker compose ps -a             # what's running, what exited
    docker compose logs api          # one service's logs
    wget -qO- localhost:8080/cgi-bin/api
    docker compose down              # stop and remove

`db` takes about 6 seconds to accept connections. `api` connects to it once at startup.
