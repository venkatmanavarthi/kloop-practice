# Users and groups

Every process runs as a **user**, and every user belongs to one or more **groups**. Files have an owner and a group, and permissions for each. The lists live in `/etc/passwd` and `/etc/group`.

    whoami; id
    id alice
    getent passwd alice            # name:x:uid:gid:comment:home:shell
    groupadd <group>
    usermod -aG <group> <user>     # -a appends: without it, the user leaves every other group
    su alice -c 'id'               # run a command as alice

## Your task

Create a group `shop`, and put `alice` and `bob` in it.
