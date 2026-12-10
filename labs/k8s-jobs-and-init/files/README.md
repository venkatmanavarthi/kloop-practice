# Jobs and init containers

    kubectl -n shop get pods,jobs,cronjobs
    kubectl -n shop logs <pod> -c <container>        # an init container's logs, too
    kubectl -n shop describe job <name>
    kubectl -n shop logs job/<name>
    kubectl -n shop create job <name> --from=cronjob/<cronjob>    # run a CronJob now
