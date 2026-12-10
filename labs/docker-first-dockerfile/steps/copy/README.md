# The build fails

`./build.sh` fails before it gets anywhere.

`docker build` runs the Dockerfile's instructions in order. `COPY <src> <dest>` copies from the **build context** (the folder you build from, here this one) into the image. The source path must exist in that folder.

## Your task

1. `./build.sh`, and read the error.
2. `ls`: where is the website actually?
3. Fix the `Dockerfile`, then `./build.sh && ./run.sh` and open `localhost:8080`.
