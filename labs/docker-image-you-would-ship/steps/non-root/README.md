# The deploy gate says no

The platform team switched on a policy: images that run as **root** don't get deployed. Their gate, `./deploy.sh`, now refuses yours.

Root in a container is root on a shared kernel. One escape bug or one bad volume mount, and it's root on the host. Running as an unprivileged user is cheap insurance.

## Your task

1. Run `./deploy.sh` and see why it refuses.
2. Make the image run as a non-root user. The usual tools: `adduser` (on BusyBox and Alpine, `adduser -S`) and the `USER` instruction.
3. Watch the start log. The app writes to `/app/data`, and a new user may not be allowed to write there.
4. Keep everything that already works: the site, the start log and the quick stop.
