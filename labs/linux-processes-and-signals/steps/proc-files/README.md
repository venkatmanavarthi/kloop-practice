# What a process has open

Everything a process has open (files, sockets, pipes) is a **file descriptor**, a number. `/proc/<pid>/fd/` lists them as links to what they point at; `lsof` reads the same for every process.

    ls -l /proc/<pid>/fd
    lsof -p <pid>
    lsof /lab/logs/web.out          # who has this file open?
    readlink /proc/<pid>/cwd        # its working directory
    tr '\0' '\n' < /proc/<pid>/environ   # its environment

## Your task

The worker logs somewhere, but not in `logs/`. Write the path of the log file the `worker` process has open into `notes/worker-log.txt`.
