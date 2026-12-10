# The container exits at once

Someone changed the `CMD`. The image builds, but the container stops as soon as it starts, with exit code 0 and no error.

A container lives exactly as long as its **main process**. Many servers "daemonize" by default: they start a background copy and the command you ran returns straight away. In a container that means the main process ended, so the container stops. Servers in containers run in the **foreground** (BusyBox `httpd` needs `-f` for that).

## Your task

1. `./build.sh && ./run.sh`, then `docker ps -a`.
2. Fix the `CMD` so the server stays in the foreground.
