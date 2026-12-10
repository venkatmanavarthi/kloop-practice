# A Deployment with no pods

The platform team gave every namespace a **ResourceQuota**. The same day, the new `report` Deployment went out. `kubectl -n shop get deploy` shows it 0/1, and `get pods` shows no report pod at all: not Pending, not failing. There's nothing to `describe`.

A ResourceQuota caps a namespace's total requests and limits. Once a quota covers, say, `limits.memory`, **every new pod must declare it**, or it's rejected when it's created. Pods are created by the Deployment's **ReplicaSet**, so that's where the error is reported.

## Your task

1. `kubectl -n shop describe rs -l app=report`, or `kubectl -n shop get events`.
2. `kubectl -n shop describe resourcequota`.
3. Get the report running, within the quota. Don't touch the quota.
