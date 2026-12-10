# Disk space

`df` shows how full each **filesystem** is; `du` adds up how much space **files** use. Together they find what fills a disk.

    df -h                                    # -h: human sizes
    df -h /data
    du -sh /data/*                           # one total per entry
    du -h --max-depth=1 /data | sort -h      # biggest last
    find /data -size +1M -exec ls -lh {} +   # big files

## Your task

Write the name of the folder in `/data` that uses the most space into `notes/biggest.txt`.
