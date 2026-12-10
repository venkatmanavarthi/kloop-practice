# The token is in the image

A security scan flagged the image: it contains the private registry token. The Dockerfile deletes the file right after using it, so how?

To "install the dependencies where they run", someone moved the install into the final stage, along with the token it needs. Each instruction adds a **layer**, and an image is all of its layers. A file copied in one layer and deleted in the next still exists in the first, so anyone with the image can pull it out (`docker save`, `docker history`). **BuildKit secrets** (`RUN --mount=type=secret`) put a file at `/run/secrets/<id>` for that one `RUN` only. It never becomes part of a layer.

## Your task

1. Prove the leak: `docker save shop:latest | grep -a -c lab-registry-token` (anything above 0 means the token is in the image).
2. Change `app/Dockerfile` and `build.sh` so the install gets the token as a build secret. `install-deps.sh` already reads `/run/secrets/registry_token`.
3. The image must still build with `./build.sh`, contain the dependencies, and contain no trace of the token.
