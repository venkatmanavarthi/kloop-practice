# shop image

A small C program, built into an image with its dependencies.

    ./build.sh                  # what CI runs
    docker run --rm shop        # prints the greeting
    docker images shop          # the size
    docker history shop         # each layer and its size

`app/install-deps.sh` stands in for a real package install: slow, and it needs the private
registry token in `app/.registry-token`.
