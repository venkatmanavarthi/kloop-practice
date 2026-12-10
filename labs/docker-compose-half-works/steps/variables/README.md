# Variables in compose.yaml

`${NAME}` in `compose.yaml` is replaced by Compose itself, **before** anything starts, from your shell's environment or from a file called `.env` next to `compose.yaml`. `${NAME:-default}` gives a fallback. `docker compose config` shows the file with every variable filled in.

    echo 'WEB_PORT=8091' > hello/.env
    # in hello/compose.yaml:   - "${WEB_PORT}:80"
    cd hello && docker compose config && docker compose up -d

## Your task

Make `hello/compose.yaml` take its host port from `${WEB_PORT}`, set `WEB_PORT=8091` in `hello/.env`, and bring it up again.
