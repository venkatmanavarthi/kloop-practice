# Permission bits

`ls -l` shows a file's permissions as three groups of `rwx`: for the **owner**, the **group**, and **others**. `r` = read, `w` = write, `x` = execute (for folders: enter). In numbers, r=4, w=2, x=1, so `750` is `rwxr-x---`.

    ls -l deploy.sh
    chown root:shop deploy.sh       # owner:group
    chmod 750 deploy.sh             # or symbolic: chmod u+x,g=rx,o= deploy.sh
    stat -c '%a %U %G' deploy.sh
    su alice -c /lab/deploy.sh

## Your task

Make `deploy.sh` runnable by root and the `shop` group, and by no one else.
