# The shop's storage and network

    /data            the shop's data disk (small, on purpose): uploads/, cache/, logs/
    save-order.sh    saves an order's documents to /data/uploads
    check-db.sh      can the app reach db.internal?
    services.sh      (re)starts the API and the database
    config/api.conf  where the API listens

Edit files outside `/lab` (like `/etc/hosts`) with `nano <file>`.
