# How the shell finds commands

When you type `ls`, the shell looks for a program called `ls` in each folder listed in the `PATH` **environment variable**, in order. `which ls` says which one it found. Programs elsewhere need a path: `./report.sh`, `/lab/bin/shopctl`.

    echo $PATH
    which ls
    shopctl status                 # command not found
    /lab/bin/shopctl status        # works
    export PATH="$PATH:/lab/bin"   # this shell only, until it exits

To keep a setting for every new interactive shell, add the line to `~/.bashrc`.

## Your task

Make `shopctl` work by name in every new terminal.
