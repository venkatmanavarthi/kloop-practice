# Mounting files into a service

A service's `volumes:` can mount a folder from your machine (a **bind mount**, `./path:/in/container`) or a named volume. Paths starting with `./` are relative to `compose.yaml`. The mount **replaces** whatever the image had at that path.

    mkdir -p hello/site && echo '<h1>Hello</h1>' > hello/site/index.html
    # in hello/compose.yaml, under web:
    #   volumes:
    #     - ./site:/www:ro
    # and serve /www instead of /etc

## Your task

Serve `hello/site/index.html` at `localhost:8091/` with a bind mount.
