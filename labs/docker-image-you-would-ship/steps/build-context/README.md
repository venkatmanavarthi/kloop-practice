# COPY can't find a folder that's right there

The build broke this morning. `app/config/` is in the project, the Dockerfile copies it, and yet:

    COPY config/ ./config/
    failed to compute cache key: "/config": not found

`docker build -t shop app` doesn't hand Docker the folder you're in. It sends a **build context**: the contents of `app/`, minus everything listed in `app/.dockerignore`. The Dockerfile can only `COPY` what's in that context.

## Your task

1. Run `docker build -t shop app` and read which `COPY` fails.
2. Find out why that folder isn't in the build context.
3. Make the image build and serve the site again. Keep `.dockerignore`: it still keeps junk out of the image.
