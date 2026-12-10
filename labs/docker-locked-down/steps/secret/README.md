# The password in plain sight

Rule 3: no secrets in environment variables. Right now anyone who can run `docker inspect shop` can read the database password, and so can every process the app starts.

The entrypoint already supports the common convention: if `DB_PASSWORD_FILE` is set, it reads the password from that file. The password is in `secrets/db_password`.

## Your task

1. Find the password: `docker inspect -f '{{.Config.Env}}' shop`.
2. Mount `secrets/db_password` into the container read-only, and point `DB_PASSWORD_FILE` at it.
3. The password must appear nowhere in `docker inspect shop`, nor in `run.sh`.
