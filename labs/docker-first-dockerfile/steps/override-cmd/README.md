# What a container runs

`CMD` is only the **default** command. Anything after the image name in `docker run` replaces it, which is handy for poking around an image:

    ./build.sh
    docker run --rm shop:v2 ls /www              # run ls instead of the web server
    docker run --rm -it shop:v2 sh               # a shell in a fresh container from the image
    docker inspect -f '{{.Config.Cmd}}' shop:v2  # the image's default command

A container stops when its command ends. `docker ps -a` shows how: `Exited (0)` is success.

## Your task

Leave a stopped container called `peek`, made from `shop:v2`, that ran `cat /www/index.html` instead of the web server.
