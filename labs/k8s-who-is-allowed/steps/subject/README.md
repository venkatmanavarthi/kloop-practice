# Forbidden again

Someone tidied up `k8s/rbac.yaml`, and CI is forbidden again. The Role looks right and the RoleBinding exists. `kubectl describe` shows nothing obviously wrong.

A RoleBinding's subject has to name exactly the identity making the request. A ServiceAccount is identified by its **name and namespace** together (`system:serviceaccount:<namespace>:<name>`), so a subject in the wrong namespace silently grants access to a different, possibly non-existent, account.

## Your task

1. `kubectl auth can-i --list -n shop --as=system:serviceaccount:shop:ci-deployer`.
2. `kubectl -n shop get rolebinding ci-deployer -o yaml`. Who does it grant access to?
3. Fix `k8s/rbac.yaml` so CI can deploy again.
