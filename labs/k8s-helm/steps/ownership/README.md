# Helm won't take it over

During last month's incident, ops created a ConfigMap of feature flags by hand:
`kubectl -n shop get cm shop-flags`. Chart 1.2.0 now manages the flags itself
(`templates/flags.yaml`). Upgrading to it fails:

    Error: UPGRADE FAILED: Unable to continue with update: ConfigMap "shop-flags" in namespace "shop"
    exists and cannot be imported into the current release: invalid ownership metadata; ...

Helm refuses to overwrite an object it didn't create: it might belong to another release, or to
someone else entirely. It **adopts** an existing object only when the object says it belongs to
this release, with the label `app.kubernetes.io/managed-by: Helm` and the annotations
`meta.helm.sh/release-name` and `meta.helm.sh/release-namespace`. Deleting the object and letting
Helm recreate it also works, but leaves a gap where the app has no flags at all.

## Your task

Upgrade the shop to chart 1.2.0, with production's values, without deleting `shop-flags` first.
