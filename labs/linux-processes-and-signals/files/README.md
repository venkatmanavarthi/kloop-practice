# The shop's server

Two services run here, started by `./services.sh`:

    web       the website, on port 8080 (busybox httpd serving www/)
    worker    processes orders in the background

    ./services.sh start|stop|restart [web|worker]
    curl localhost:8080/
