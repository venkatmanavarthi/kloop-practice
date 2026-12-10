# The name is already in use

Someone removed a line from `run.sh` that "looked useless". Now running it a second time fails: `Conflict. The container name "/web" is already in use`.

Container names are unique. A stopped container still holds its name (and its logs) until it's **removed**: `docker rm`, or `docker rm -f` to stop and remove in one go. (`docker run --rm` removes a container automatically when it stops.)

## Your task

1. Run `./run.sh` twice. Read the error.
2. Fix `run.sh` so it can be run again and again, each time replacing the old container.
