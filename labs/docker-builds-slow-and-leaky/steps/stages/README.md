# Build stages

A Dockerfile can have several `FROM`s. Each starts a new **stage** with a clean filesystem; `AS name` names it. Only the **last** stage becomes the image. `COPY --from=<stage>` copies files out of an earlier stage, so tools used to build stay behind.

    FROM busybox:1.36 AS build
    RUN mkdir /out && echo "built at $(date)" > /out/result.txt

    FROM busybox:1.36
    COPY --from=build /out/result.txt /result.txt
    CMD ["cat", "/result.txt"]

## Your task

Write `stages/Dockerfile` with two stages: the first creates a file, the final one copies only that file in. Build it as `stages:1`.
