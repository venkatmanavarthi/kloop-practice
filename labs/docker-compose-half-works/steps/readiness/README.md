# Started isn't ready

After a server reboot, the shop stays down until someone runs `docker compose up -d` a second time. The api has `depends_on: [db]`, so why doesn't it work the first time?

`depends_on` only orders **container starts**. Compose starts `db`, then starts `api` straight away. It doesn't know when the database inside is ready to accept connections. A **healthcheck** tells Docker how to test that. `depends_on` with `condition: service_healthy` waits for it to pass.

## Your task

1. `docker compose down`, then `docker compose up -d --build`. Check `docker compose ps -a` and `docker compose logs api`.
2. Add a healthcheck to `db`. Its `/ready` page answers once it accepts connections (`wget` is in the image).
3. Make `api` wait until `db` is healthy. The shop must come up on the first `docker compose up`, with the api never restarting.
