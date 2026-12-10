# Yesterday's orders are gone

Everything works, until someone runs `./run.sh` again to roll out a change. Every order placed since the last deploy disappears, and the database is back to its single sample order.

A container's filesystem lives and dies with the container. `run.sh` removes the containers and creates new ones, so anything the database wrote inside its own filesystem goes with them. Data that must outlive a container belongs in a **volume**.

## Your task

1. Place an "order": `docker exec db sh -c 'echo "[{\"id\": 2, \"item\": \"pear\", \"qty\": 1}]" > /data/orders.json'`.
2. Check it shows up at `localhost:8080/cgi-bin/orders`, run `./run.sh`, then check again.
3. Fix `run.sh` so the orders survive a redeploy.
