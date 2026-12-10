# Crashes before you can look

The new ledger service crash-loops. Its container exits within a second, and `kubectl logs`
shows nothing: the start script writes its log to a file inside the container, which goes with it.
There's never a running container to exec into, or to target with an ephemeral container.

`kubectl debug --copy-to` makes a **copy** of the pod with changes: a different command, extra
containers, other images. Run the copy with a command that just waits, then exec into it and start
the app by hand, where you can watch it fail.

    kubectl -n shop debug <pod> --copy-to=ledger-debug --container=ledger -- sleep 1d
    kubectl -n shop exec -it ledger-debug -- sh

The copy is a bare pod. It drops the original's labels unless you pass `--keep-labels` (and then a
Service that selects the app would send it real traffic), and no controller owns it: nothing
cleans it up but you.

## Your task

Get the ledger running, and delete your debug copy.
