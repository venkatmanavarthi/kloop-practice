# Connection refused, and no netstat

Other services call pricing at `http://pricing`. The Service was added this morning, and every call
is refused:

    kubectl -n shop exec deploy/shopper -- wget -qO- -T 3 http://pricing

`kubectl -n shop get endpoints pricing` lists the pod, so the Service selects it. "Connection
refused" means something answered: the pod's IP, on a port where nothing listens.

All containers in a pod share one network namespace, debug containers included. So from a debug
container, `netstat -tln` shows every socket the **app** listens on.

## Your task

Find the port pricing actually listens on, and fix the Service so other services reach it on port 80.
