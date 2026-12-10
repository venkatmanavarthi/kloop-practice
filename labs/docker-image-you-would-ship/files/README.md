# shop

A small web app packaged as a container image. The image is built from `app/`:

    docker build -t shop app
    docker run --rm -p 8080:8080 shop

Then, in another terminal tab (or after `-d`):

    wget -qO- localhost:8080
