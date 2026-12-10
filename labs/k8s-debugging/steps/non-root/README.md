# The debug container won't start

Security hardened pricing: the pod now has `runAsNonRoot: true`, so no container in it may run as
root. A new pod rolled out with a new token. The on-call engineer tried the usual
`kubectl debug -it ... --target=pricing --profile=general -- sh`, and it just hangs.

Ephemeral containers are part of the pod, so the pod's security rules apply to them. `busybox`
runs as root unless told otherwise, so the kubelet refuses to start it. And as some other non-root
user, you couldn't read the app's files through `/proc/1/root` either: a non-root process may only
look inside another process that runs as the **same user**.

`kubectl debug --profile=...` picks a preset security context (`general`, `baseline`,
`restricted`, `netadmin`, `sysadmin`); `--custom=FILE` adds your own settings to the debug container:

    # debug.yaml
    securityContext:
      runAsUser: 1234

## Your task

Read the new pricing pod's token into `notes/token.txt`, without weakening the pod's security.
