# Search files

`grep` prints the lines that match a pattern; `-c` counts them, `-i` ignores case, `-v` inverts, `-r` searches folders. `wc -l` counts lines. `find` searches for **files** by name, size, age…

    grep ERROR logs/app.log
    grep -c ERROR logs/app.log
    grep -v INFO logs/app.log | head
    find . -name '*.conf'
    find / -name 'passwd' 2>/dev/null       # 2>/dev/null hides "Permission denied" noise

## Your task

1. Write how many `ERROR` lines `logs/app.log` has into `notes/errors.txt`.
2. Someone left a backup of the settings somewhere under `config/`. Write its path (as `find .` prints it, or absolute) into `notes/backup.txt`.
