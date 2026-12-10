# Pipes

`|` feeds one command's output into the next, so small tools combine into answers. Each line of `logs/access.log` starts with the client's address.

    cut -d' ' -f1 logs/access.log | head                 # field 1, split on spaces
    cut -d' ' -f1 logs/access.log | sort | uniq | wc -l  # how many different clients
    cut -d' ' -f1 logs/access.log | sort | uniq -c       # requests per client
    ... | sort -rn | head -n 3                           # numerically (-n), largest first (-r)

`uniq` only merges **adjacent** duplicates: that's why it comes after `sort`.

## Your task

Write the address that sent the most requests (just the address) into `notes/top-client.txt`.
