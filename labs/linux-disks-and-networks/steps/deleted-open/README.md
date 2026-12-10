# The disk is full, but nothing is using it

It's full again. This time someone already found a huge `trace.log` and deleted it, yet:

    df -h /data                  # still full
    du -sh /data                 # but the files add up to much less

## Your task

Get the space back. (A file is only really deleted when no process has it open any more.)
