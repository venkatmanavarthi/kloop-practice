# Unable to find image

A fresh machine, CI for example, runs `./build.sh && ./run.sh`. The build works, then `docker run` says `Unable to find image 'shop:v2' locally` and fails trying to download it.

An image is named `repository:tag`, like `shop:v2`. With no tag, Docker uses `latest`. `docker run` looks for the exact name and tag locally, and if it isn't there, tries to **pull** it from a registry (Docker Hub by default).

## Your task

1. `docker images shop`. Which tags exist?
2. Make `./build.sh` produce the image `./run.sh` runs.

The check starts from a clean slate: it deletes the `shop` images first.
