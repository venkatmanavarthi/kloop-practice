# Who is allowed

RBAC for the shop's cluster. Everything is in `k8s/rbac.yaml`.

    kubectl auth can-i <verb> <resource> -n <ns> --as=system:serviceaccount:<ns>:<name>
    kubectl auth can-i --list -n shop --as=system:serviceaccount:shop:ci-deployer
    kubectl auth can-i get secret/api-config -n shop --as=jane --as-group=shop-devs
    kubectl get roles,rolebindings -n shop
    kubectl get clusterrolebindings -o wide | grep -v system:

`--as` makes kubectl act as someone else, so you can test their access without their credentials.
