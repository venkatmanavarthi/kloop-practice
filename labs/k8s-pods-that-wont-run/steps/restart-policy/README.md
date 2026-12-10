# When a container ends

A pod's `restartPolicy` says what happens when its container exits: `Always` (the default, and the only choice in a Deployment) starts it again, `OnFailure` only after an error, `Never` leaves it. A pod whose containers all finished successfully is `Completed` (phase `Succeeded`).

Restarted containers count up in the `RESTARTS` column. One that keeps failing is restarted with a growing delay, shown as **CrashLoopBackOff**.

    kubectl -n shop get pods
    kubectl -n shop logs <pod> --previous      # the logs of the container before the last restart

## Your task

Create a pod called `oneshot` in `shop` that prints `done` and finishes, and isn't restarted: it should end up `Completed`.
