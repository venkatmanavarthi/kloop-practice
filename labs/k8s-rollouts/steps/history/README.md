# Rollout history

Every change to a Deployment's pod template creates a new **ReplicaSet**, a **revision**. Old ReplicaSets are kept, scaled to zero, so you can go back. `kubectl rollout` works with them:

    kubectl -n shop rollout history deploy/api
    kubectl -n shop rollout history deploy/api --revision=2     # what that revision ran
    kubectl -n shop get rs -l app=api                          # one ReplicaSet per revision
    kubectl -n shop annotate deploy/api kubernetes.io/change-cause="why I changed it"   # shown in history

## Your task

Write the Deployment `api`'s **current** revision number into `notes/revision.txt`.
