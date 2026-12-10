# Volumes outlive containers

A container's own files disappear when the container is removed. A **named volume** is storage Docker manages separately: mount it into any container with `-v <name>:<path>`, and it keeps its contents after the containers using it are gone.

    docker volume create notes
    docker run --rm -v notes:/data busybox:1.36 sh -c 'echo "remember me" > /data/hello.txt'
    docker run --rm -v notes:/data busybox:1.36 cat /data/hello.txt     # a different container, same data
    docker volume ls
    docker volume inspect notes

## Your task

Create a volume called `notes` holding `/hello.txt`, written by one container and readable from another.
