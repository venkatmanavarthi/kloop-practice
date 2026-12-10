# A Secret in another namespace

The api now needs the payments team's API key. Someone added `PAYMENTS_KEY` to `k8s/api.yaml`, pointing at the `payments-key` Secret. The new pods never start, and the old ones keep running the old version.

A pod can only use Secrets and ConfigMaps from **its own namespace**. There's no way to reference another namespace's Secret. The usual answer is a copy in the namespace that needs it, kept in sync by whatever manages secrets.

## Your task

1. `kubectl -n shop get pods`, then `kubectl -n shop describe pod` on the new one. Read the events.
2. Find where `payments-key` actually lives.
3. Make the key available to the api, and get the rollout to finish.
