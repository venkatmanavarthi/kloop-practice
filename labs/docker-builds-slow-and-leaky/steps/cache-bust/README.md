# Cached locally, rebuilt in CI

The dependency install is cached on your machine now, but CI still reinstalls everything on every build, even when nothing changed. CI runs `./build.sh`, which stamps each image with a unique `BUILD_ID`.

A build argument (`ARG`) is part of the environment of every `RUN` that comes after it. If its value differs from the cached build, **the first `RUN` after the `ARG` misses the cache**, whether or not it uses the value, and so does everything after it.

## Your task

1. Run `./build.sh` twice without changing anything. Watch the second build.
2. Find where `BUILD_ID` is declared in `app/Dockerfile`, and what comes after it.
3. Make a rebuild with nothing changed come from the cache, while each image still gets its `build-id` label.
