# One api isn't enough

Traffic is up, and the plan is to run three copies of the api:

    docker compose up -d --scale api=3

It fails. Fix it so the api can scale, and the website spreads its calls across the copies.

Only one container can bind a given **host** port. Inside a Compose network, services talk to each other by **service name** on the **container** port, and the name resolves to every running copy. Publishing a port is only for traffic from outside.

## Your task

1. Run the scale command and read the error.
2. Make `api` scalable without breaking the website. Nothing outside Docker needs to reach the api.
3. With three copies, `wget -qO- localhost:8080/cgi-bin/api` a few times: `served_by` should change.
