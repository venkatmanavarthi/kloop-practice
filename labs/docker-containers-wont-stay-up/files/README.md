# shop

Two containers: `db` holds the orders, and `api` serves them on port 8080.
The images are already built (`shop-api` from `api/`, `shop-db` from `db/`).

Start (or restart) everything with:

    ./run.sh

Then try:

    wget -qO- localhost:8080/health
    wget -qO- localhost:8080/cgi-bin/orders

Useful: `docker ps -a`, `docker logs <name>`, `docker inspect <name>`, `docker exec -it <name> sh`.
