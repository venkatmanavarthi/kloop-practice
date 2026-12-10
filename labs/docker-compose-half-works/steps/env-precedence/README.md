# The password is right there

A teammate "made the password configurable" and now the api won't start. `api.env` clearly has `DB_PASSWORD=s3cret`, yet the api says the password is empty.

Compose fills a service's environment from several places. Values under `environment:` **override** values from `env_file:`. And `${VAR}` in `compose.yaml` is substituted by Compose itself, from your shell or a `.env` file next to `compose.yaml`, **not** from the service's `env_file`. An unset `${VAR}` becomes an empty string, with only a warning.

## Your task

1. `docker compose up -d --build` and read the warning it prints. `docker compose config` shows what each service really gets.
2. Fix it so the api gets the password from `api.env`.
3. Don't put the password in `compose.yaml`: that file is committed to git.
