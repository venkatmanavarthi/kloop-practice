# Out of time

The image-resize Job has 6 batches of about 5 seconds each, and must finish within 20 seconds (`activeDeadlineSeconds`). It never does: it's marked failed with `DeadlineExceeded`, part-way through.

`completions` is how many pods must succeed; `parallelism` is how many may run **at once**. With a parallelism of 1, a Job runs its pods one after another. Once `activeDeadlineSeconds` passes, the Job is stopped and failed, whatever is left.

## Your task

1. `kubectl -n shop describe job resize`. How far did it get?
2. Make all 6 batches finish within the 20-second deadline. Keep the deadline and the 6 completions.
