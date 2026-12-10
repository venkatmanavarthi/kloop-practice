# What can it do?

`kubectl auth can-i --list` prints every permission a subject has in a namespace: the quickest way to review a ServiceAccount. `kubectl get rolebindings,clusterrolebindings -A -o wide` shows who is bound to what.

    kubectl auth can-i --list -n shop --as=system:serviceaccount:shop:reader
    kubectl -n shop get rolebindings -o wide
    kubectl get clusterrolebindings -o wide | grep shop

## Your task

The `reader` ServiceAccount from the first step has been set up again (the steps since replaced every Role in `shop`). Find which **verbs** it may use on `pods` in `shop`, and write them, comma-separated, in alphabetical order, into `notes/reader-verbs.txt`.
