# It stops straight away

A teammate tidied up `run.sh`. Now the container stops a moment after it starts: `docker ps` doesn't list it, `docker ps -a` shows it `Exited (1)`.

A container runs as long as its main process does. When it stops, the container stops, and whatever it printed is kept: **`docker logs`** works on stopped containers too. It's the first place to look.

## Your task

1. `./run.sh`, then `docker ps -a` and `docker logs web`.
2. Fix `run.sh` so the container keeps running, with the shop's name, Corner Shop, on its home page.
