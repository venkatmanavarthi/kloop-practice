# Every build reinstalls everything

CI builds take a minute and a half, even for a one-word change to the greeting. The log shows `install-deps` fetching all 40 packages, every single time.

Docker caches each instruction's result as a **layer**. A layer is reused only if its instruction and **everything before it** are unchanged, including the files a `COPY` brings in. Once one layer misses the cache, every layer after it is rebuilt.

## Your task

1. Build twice with `./build.sh`. Then change a word in `app/src/greeting.txt` and build again. Which steps run, and which say `CACHED`?
2. Work out which `COPY` invalidates the dependency install.
3. Reorder `app/Dockerfile` so that changing the source doesn't reinstall dependencies. Changing `deps.txt` still should.
