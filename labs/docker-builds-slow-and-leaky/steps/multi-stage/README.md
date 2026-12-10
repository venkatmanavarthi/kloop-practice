# 140 MB to print one line

Someone collapsed the Dockerfile into a single stage "to make it easier to read". It works, but the image went from about 8 MB to about 140 MB. Every server that pulls it now downloads a C compiler it will never use.

A **multi-stage build** has more than one `FROM`. Early stages have the tools to build. The final stage starts clean and copies in only what's needed at runtime (`COPY --from=<stage>`). Everything else is left behind.

## Your task

1. `./build.sh`, then `docker images shop` and `docker history shop`. Which layer is huge?
2. Split `app/Dockerfile` into a build stage and a small final stage.
3. Get the image under 20 MB. It must still print the greeting and carry the installed dependency list (`/opt/deps/installed.txt`).
