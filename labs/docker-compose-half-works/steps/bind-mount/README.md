# The site is gone

Someone added a volume to `web` "so we can live-edit the site without rebuilding". Now `localhost:8080` answers 404 for every page, though the image clearly contains the site.

A **bind mount** puts a host folder **on top of** a path in the container. Whatever the image had at that path is hidden, not merged. And if the host folder doesn't exist, Docker creates it, empty.

## Your task

1. `wget -qO- localhost:8080/`. Then compare `docker compose exec web ls -la /www` with `docker run --rm lab-web ls -la /www`.
2. Find which host folder is mounted, and what it contains.
3. Get the site back: the home page and `/cgi-bin/api` must both work.
