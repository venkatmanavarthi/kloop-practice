# Build and run the shop

Read `app/Dockerfile`. `WORKDIR` sets the folder later instructions work in; `RUN` runs a command **while building** (its result is saved in the image); `CMD` is what containers run.

`docker build` sends the folder you name (the **build context**) to the builder; `COPY` can only see files in it.

    docker build -t shop app
    docker run -d --name shop-learn -p 8090:8080 shop
    wget -qO- localhost:8090/
    docker history shop        # one layer per instruction, with sizes

## Your task

Build the image as `shop` and leave a container `shop-learn` serving it on `localhost:8090`.
