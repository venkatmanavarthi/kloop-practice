# The shop, locked down

`./run.sh` builds nothing: it (re)starts the `shop` container from the `shop` image.
Rebuild the image with `docker build -t shop app` if you change `app/`.

    docker logs shop
    docker inspect shop      # HostConfig: ReadonlyRootfs, CapDrop, CapAdd, PortBindings; Config.Env
    wget -qO- localhost:8080/     # the shop
    wget -qO- 127.0.0.1:9000/     # the admin pages

The security team's policy for production containers is in `POLICY.md`.
