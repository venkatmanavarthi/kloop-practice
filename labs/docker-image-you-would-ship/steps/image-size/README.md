# A 130 MB image for a 1 KB website

Someone simplified the Dockerfile to a single `COPY . .`. It builds and runs, but the image went from about 8 MB to over 130 MB, and every deploy now pushes all of it.

Every file in the build context that a `COPY` picks up becomes part of a layer, and layers are what you push, pull and store.

## Your task

1. Build it and check the size: `docker build -t shop app && docker images shop`.
2. Find what's taking the space. `docker history shop` shows the size of each layer. `du -sh app/*` shows what's in the context.
3. Get the image under 25 MB. Keep `app/fixtures/` in the project: the integration tests need it.
