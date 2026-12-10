# Run a Job

A **Job** runs pods until a set number **succeed**, then stops: migrations, reports, one-off fixes. If a pod fails, the Job retries it, up to `backoffLimit` times.

    kubectl -n shop create job hello-job --image=busybox:1.36-musl -- sh -c 'echo "report done"'
    kubectl -n shop get jobs                       # COMPLETIONS 1/1
    kubectl -n shop logs job/hello-job
    kubectl -n shop describe job hello-job

## Your task

Run a Job called `hello-job` in `shop` that completes successfully.
