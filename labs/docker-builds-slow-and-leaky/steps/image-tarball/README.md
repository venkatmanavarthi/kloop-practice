# An image is just files

`docker save` writes an image as a tar archive: one archive per layer, plus JSON describing them. Anyone who can pull an image can unpack every layer, including files a later layer deleted.

A demo image, `leaky-demo`, was built with a password file that a later step "removed":

    docker history --no-trunc leaky-demo
    mkdir -p /tmp/img && docker save leaky-demo | tar -x -C /tmp/img
    ls /tmp/img/blobs/sha256/                        # the layers
    for l in /tmp/img/blobs/sha256/*; do tar -tf "$l" 2>/dev/null | grep -q password && echo "$l"; done

## Your task

Recover the password from the deleted file and write it into `notes/found.txt`.
