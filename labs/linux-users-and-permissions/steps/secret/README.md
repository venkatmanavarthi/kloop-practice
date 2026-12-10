# Anyone can read the database password

`config/db.env` holds the database password. Only the shop's app, running as `shopapp`, needs it, but:

    su bob -c 'cat /lab/config/db.env'

## Your task

Make sure `shopapp` can still read it, and no other user (except root) can.
