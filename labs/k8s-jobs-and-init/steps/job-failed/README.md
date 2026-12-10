# The migration failed

The release's database migration Job failed: `kubectl -n shop get jobs` shows `migrate` with 0 completions, and it isn't retrying any more.

A Job retries failed pods (with growing delays) until it has `backoffLimit` failures, then gives up for good. A Job's pod template **can't be changed** after it's created, so editing the YAML and applying fails. To run a fixed version, delete the Job and create it again.

## Your task

1. `kubectl -n shop describe job migrate`, and `kubectl -n shop logs job/migrate`.
2. Fix `k8s/migrate.yaml`.
3. Run the migration again, and get it to complete.
