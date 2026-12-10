# Today's specials

The shop wants a specials page that staff can update without rebuilding the image. The page is `specials/today.html`, in this folder. It should be served at `localhost:8080/specials/today.html`.

A **bind mount** (`-v /host/path:/container/path`) makes a folder on the host appear inside the container. Changes on either side show up on the other straight away. Docker needs an absolute host path: `"$PWD/specials"`. Add `:ro` to make it read-only inside the container.

## Your task

1. `docker exec web ls /www`: where does the web server serve files from?
2. Mount the `specials` folder so the page is served at `/specials/today.html`.
3. Change the page, and see it change without restarting anything.
