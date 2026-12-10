# A bad release

At 2 a.m. someone upgraded the shop to an image tag that doesn't exist. `helm upgrade` reported
success: it applied the objects and returned, without waiting for pods. The Deployment's rolling
update stopped at the first new pod that couldn't start, so the old pods still serve, but the
rollout is stuck and the release is broken.

Every revision is kept, with its values and manifests:

    helm -n shop history shop
    helm -n shop rollback shop [REVISION]       # re-apply an earlier revision, as a new one

(`helm upgrade --wait --timeout 2m` waits for the rollout and marks the release failed if it doesn't
finish; `--atomic` also rolls it back on its own.)

## Your task

Get the shop back to a working release, through Helm.
