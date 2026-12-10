# Shared folders

A new file gets its creator's user and **primary group** as owner and group, and permissions from the creator's **umask**. In a folder with the **setgid** bit (`chmod g+s`, shown as `s` in `ls -l`), new files get the **folder's** group instead, which is what a team folder needs.

    umask                         # 0022: new files are 644, new folders 755
    mkdir shared && chown root:shop shared && chmod 2770 shared
    ls -ld shared                 # drwxrws---
    su alice -c 'touch /lab/shared/x' && ls -l shared

## Your task

Create `shared/`, owned by group `shop`, where the team can read and write, others get nothing, and new files belong to `shop`.
