# Running a script

To run a file as `./name`, it needs the **execute permission** (`chmod +x name`) and a **shebang**: a first line saying which program runs it, like `#!/usr/bin/env bash` or `#!/usr/bin/env python3`. Without the shebang, the shell guesses; without `+x`, you get `Permission denied`.

    ls -l run.sh                 # -rwxr-xr-x: x means executable
    head -n 1 run.sh
    file run.sh                  # also spots Windows line endings (CRLF)

## Your task

Write `hello.sh` that prints `hello`, and make `./hello.sh` run.
