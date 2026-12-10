# The app can't reach its database

The database moved onto this machine last week (it listens on `127.0.0.1:5432`), but the app can't reach it:

    ./check-db.sh

## Your task

Make `./check-db.sh` pass, without changing the script: the app reads the same name.

In a container, `/etc/hosts` is mounted from outside, so tools that replace the file (`sed -i`) fail with "Device or resource busy". Change it in place instead:

    grep -v 'old line' /etc/hosts > /tmp/hosts && cat /tmp/hosts > /etc/hosts
