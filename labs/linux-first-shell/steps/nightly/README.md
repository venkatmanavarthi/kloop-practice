# The nightly backup never runs

`shopctl` works in your terminal now, but the nightly backup keeps failing. The scheduler starts `nightly.sh` the way schedulers like cron do: with almost no environment, and without reading `~/.bashrc`.

Try it like the scheduler does:

    env -i /bin/bash ./nightly.sh

## Your task

Make `nightly.sh` work even from an empty environment.
