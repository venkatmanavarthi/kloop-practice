# Processes

Every running program is a **process**, with a number (**PID**), a parent, a user, and a command line.

    ps aux                         # every process: user, PID, CPU%, memory, command
    ps -ef --forest                # with parents, as a tree
    pgrep -a httpd                 # PIDs and commands that match a name
    top                            # live, busiest first (q quits; top -bn1 prints once)
    cat run/web.pid                # services often write their PID to a file
    ls /proc/<pid>/                # the kernel's view of one process

## Your task

Write the PID of the website's server process (`busybox httpd`) into `notes/web-pid.txt`.
