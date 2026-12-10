# Your first compose.yaml

Docker Compose runs a set of containers from one file: each **service** says its image (or what to build), ports, settings and volumes. `docker compose up -d` creates them all, on a network of their own where they find each other by service name.

    services:
      web:
        image: busybox:1.36
        command: ["httpd", "-f", "-p", "80", "-h", "/etc"]
        ports:
          - "8090:80"

`docker compose up -d`, `ps`, `logs <service>`, `down`, run in the folder with `compose.yaml`. The **project name** defaults to the folder's name, and containers are named `<project>-<service>-1`.

## Your task

Write `hello/compose.yaml` with one service, `web`, serving files on `localhost:8090`, and bring it up from the `hello` folder.
