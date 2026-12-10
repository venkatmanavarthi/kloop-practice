# One Secret, not all of them

The shop developers (group `shop-devs`) need to read the api's feature flags, stored in the Secret `api-config`. The same namespace has `db-password`, which they must not see.

Rules can be narrowed to specific objects with `resourceNames`. That works for verbs that name one object, like `get`. A `list` or `watch` returns everything of that kind, so `resourceNames` can't restrict it: never grant `list` on Secrets to someone who may see only one.

## Your task

1. Test as a developer: `kubectl -n shop get secret api-config --as=jane --as-group=shop-devs`.
2. Let the group `shop-devs` get the `api-config` Secret, and nothing else.
