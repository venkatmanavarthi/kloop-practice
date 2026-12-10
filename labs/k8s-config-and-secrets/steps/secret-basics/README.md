# Secrets are encoded, not encrypted

A **Secret** is like a ConfigMap for sensitive values. Its values are stored **base64-encoded**, which is not encryption: anyone who can read the Secret can decode it. Protect Secrets with RBAC (who may read them), not with the encoding.

    kubectl -n shop get secret demo-login -o yaml
    kubectl -n shop get secret demo-login -o jsonpath='{.data.password}' | base64 -d
    kubectl -n shop create secret generic mine --from-literal=token=abc   # kubectl does the encoding

## Your task

Decode the `password` in the Secret `demo-login`, and write it into `notes/password.txt`.
