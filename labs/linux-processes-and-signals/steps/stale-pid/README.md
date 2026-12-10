# The worker won't start after a crash

The worker crashed overnight (killed by the out-of-memory killer). Now it won't come back:

    ./services.sh start worker

## Your task

Make `./services.sh start` handle a service that died without cleaning up, then start the worker.
