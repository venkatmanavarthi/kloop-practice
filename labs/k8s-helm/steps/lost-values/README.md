# One pod and a dev banner

A teammate pinned the image tag with a quick `helm upgrade ... --set image.tag=1.36-musl`. Since
then production runs one pod, and the homepage says "dev build".

`helm upgrade` doesn't start from the last revision's values: it starts from the chart's defaults
and adds **only** what that command passes. Leave out `-f values-prod.yaml` and every production
setting is gone. (`--reuse-values` keeps the last revision's values instead, but then it also
ignores changes to the chart's own defaults: most teams pass their values files every time.)

## Your task

1. `helm -n shop history shop` and `helm -n shop get values shop`.
2. Put production back. Do it through Helm, so the next upgrade doesn't undo it.
