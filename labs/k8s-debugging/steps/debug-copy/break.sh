set -e
cd "$LAB_DIR"
cat > k8s/ledger.yaml <<'YAML'
# The ledger service.
apiVersion: v1
kind: ConfigMap
metadata:
  name: ledger
  namespace: shop
data:
  start.sh: |
    #!/bin/sh
    exec >/tmp/ledger.log 2>&1
    echo "ledger: starting"
    conf=/etc/ledger/conf/ledger.conf
    [ -r "$conf" ] || { echo "ledger: can't read $conf"; exit 1; }
    . "$conf"
    echo "ledger: using database $DB_HOST"
    exec sleep infinity
  database.conf: |
    DB_HOST=ledger-db.shop.svc
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ledger
  namespace: shop
spec:
  replicas: 1
  selector:
    matchLabels: {app: ledger}
  template:
    metadata:
      labels: {app: ledger}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: ledger
          image: busybox:1.36-musl
          command: ["sh", "/app/start.sh"]
          volumeMounts:
            - {name: app, mountPath: /app}
            - {name: conf, mountPath: /etc/ledger/conf}
      volumes:
        - name: app
          configMap:
            name: ledger
            items: [{key: start.sh, path: start.sh}]
        - name: conf
          configMap:
            name: ledger
            items: [{key: database.conf, path: database.conf}]
YAML
kubectl apply -f k8s/ledger.yaml >/dev/null
