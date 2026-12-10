# cpu: <unknown>

The search team copied the api's HPA for their new service. Their HPA has never scaled anything:
`kubectl -n shop get hpa search` shows `cpu: <unknown>/60%`.

`<unknown>` means the HPA couldn't compute the metric. Its conditions say why: `describe` shows
**AbleToScale**, **ScalingActive** and **ScalingLimited**, each with a reason and message, and the
Events below them.

## Your task

1. `kubectl -n shop describe hpa search`.
2. Get the search HPA working. Keep it scaling on CPU utilization.
