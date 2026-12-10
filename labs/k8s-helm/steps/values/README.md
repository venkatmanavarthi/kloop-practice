# Values for production

The chart's `values.yaml` holds defaults: one replica and a dev banner. Each environment layers
its own values on top, most specific last:

    helm upgrade RELEASE CHART -n NS -f values-prod.yaml          # a file
    helm upgrade RELEASE CHART -n NS -f values-prod.yaml --set replicaCount=5   # and one override

`helm upgrade` renders the chart again with those values and applies the difference, as a new
revision. `helm -n NS get values RELEASE` shows what the current revision was given.

## Your task

Upgrade the shop release with production's values, `values-prod.yaml`.
