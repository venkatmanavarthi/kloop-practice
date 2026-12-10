# Write a Dockerfile

A **Dockerfile** is the recipe for an image. Each line is an instruction:

    FROM busybox:1.36                  # start from an existing image
    COPY message.txt /message.txt      # copy a file from the build folder into the image
    CMD ["cat", "/message.txt"]        # the command a container runs by default

`docker build -t <name>:<tag> <folder>` builds an image from the Dockerfile in a folder (the **build context**). `docker run <name>:<tag>` runs it.

## Your task

1. Create `hello/message.txt` with any message, and `hello/Dockerfile` that prints it.
2. Build it as `hello:1`, and run it: `docker build -t hello:1 hello && docker run --rm hello:1`.
