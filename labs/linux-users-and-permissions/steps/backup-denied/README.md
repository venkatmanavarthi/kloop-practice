# The backup fails every night

The nightly backup has been failing. It runs as the `backup` user:

    su backup -c /lab/backup.sh

## Your task

Make the backup work, without opening `backups/` to everyone on the server.
