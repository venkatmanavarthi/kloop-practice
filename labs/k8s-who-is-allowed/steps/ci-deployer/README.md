# CI can't deploy

The CI pipeline deploys the shop with its own identity, the `ci-deployer` ServiceAccount. Every deploy fails with `Forbidden`.

Kubernetes denies everything that isn't explicitly allowed. A **Role** lists what may be done (verbs on resources, in one namespace), and a **RoleBinding** grants a Role to subjects: users, groups or ServiceAccounts. Deployments live in the `apps` API group, not the core group (`""`).

## Your task

1. Act as CI: `kubectl --as=system:serviceaccount:shop:ci-deployer apply -f k8s/app.yaml`.
2. Add a Role and a RoleBinding to `k8s/rbac.yaml` so CI can apply `k8s/app.yaml`. Apply it.
3. Grant only what deploying needs: CI must not be able to read Secrets or touch other namespaces.
