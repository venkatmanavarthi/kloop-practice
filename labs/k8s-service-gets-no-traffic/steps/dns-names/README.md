# Service DNS names

Every Service gets a DNS name: `<service>.<namespace>.svc.cluster.local`. Inside the **same** namespace, the short name `<service>` is enough; from another namespace you need at least `<service>.<namespace>`. `/etc/resolv.conf` in a pod shows the search list that makes short names work.

    kubectl -n tools exec deploy/debug -- cat /etc/resolv.conf
    kubectl -n tools exec deploy/debug -- nslookup catalog.catalog.svc.cluster.local
    kubectl -n tools exec deploy/debug -- wget -qO- http://catalog.catalog/items.json

## Your task

Write the catalog Service's **full** DNS name into `notes/fqdn.txt`.
