# The release that never finishes

Last night's maintenance went fine. This morning's checkout release has been rolling out for ten
minutes: `kubectl -n shop rollout status deploy/checkout` waits and waits.

A rolling update starts a new pod before it stops an old one. If no node will take the new pod, the
rollout simply waits: the old pods keep serving, so nothing looks down, but nothing ships either.

## Your task

1. `kubectl -n shop get pods`, and `describe` the one that's Pending.
2. Get the release out.
