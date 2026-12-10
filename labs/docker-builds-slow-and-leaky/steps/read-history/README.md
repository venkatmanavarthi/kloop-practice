# Read an image's history

Every instruction in a Dockerfile adds a **layer**; `docker history` lists them, newest first, with the instruction that made each and its size. It's the first tool for "why is this build slow" and "why is this image big".

    ./build.sh
    docker history shop:latest
    docker history --no-trunc --format '{{.Size}}	{{.CreatedBy}}' shop:latest | sort -h | tail -n 3

Watch a build too: BuildKit prints each step, and `CACHED` for steps it reused.

## Your task

Find the instruction that adds the **largest** layer to `shop:latest`, and write it (the `RUN`, `COPY`… line as `docker history` shows it) into `notes/largest.txt`.
