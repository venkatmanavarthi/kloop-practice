# Roles and bindings

Kubernetes denies everything that isn't allowed. A **Role** lists what may be done in one namespace (`verbs` on `resources`); a **RoleBinding** grants a Role to **subjects**: users, groups or ServiceAccounts (the identities pods run as). `ClusterRole` and `ClusterRoleBinding` do the same cluster-wide.

    kubectl -n shop create serviceaccount reader
    kubectl -n shop create role pod-reader --verb=get,list,watch --resource=pods
    kubectl -n shop create rolebinding reader-reads-pods --role=pod-reader --serviceaccount=shop:reader

`kubectl auth can-i` asks the API server, and `--as` asks on someone's behalf:

    kubectl auth can-i list pods -n shop --as=system:serviceaccount:shop:reader
    kubectl auth can-i delete pods -n shop --as=system:serviceaccount:shop:reader

## Your task

Make the ServiceAccount `reader` in `shop` able to get, list and watch pods in `shop`, and nothing else.
