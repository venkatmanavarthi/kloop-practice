# bad address 'db'

Someone removed the "unnecessary" network from `run.sh`. Health still says `ok`, but the orders endpoint now answers:

    {"error": "can't reach the orders db at http://db:8081"}

On Docker's **default bridge** network, containers can reach each other by IP address only. Name resolution (`db` → its IP) is a feature of **user-defined networks**, where Docker runs a DNS server for the containers attached to them.

## Your task

1. Try it from inside the API: `docker exec api nslookup db` and `docker exec api wget -qO- http://db:8081/orders.json`.
2. Compare `docker inspect -f '{{json .NetworkSettings.Networks}}' api` with what you'd need.
3. Fix `run.sh` so the API reaches the database **by name**. Hard-coding an IP address breaks on the next restart, so keep `DB_URL=http://db:8081`.
