# Where the size comes from

An image is a stack of **layers**, one per instruction that changes files (`COPY`, `ADD`, `RUN`). Its size is the sum of the layers. `docker history <image>` lists them with their sizes, newest first, so you can see exactly which instruction made an image big.

    docker build -t shop app
    docker images shop
    docker history shop
    docker history --no-trunc --format '{{.Size}}	{{.CreatedBy}}' shop

## Your task

Write the size of the `shop` image, in MB as `docker images` shows it (for example `4.27MB`), into `notes/size.txt`.
