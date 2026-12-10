# Other servers can't reach the API

From this machine, the API answers:

    curl -s localhost:8080/

But the web servers on the network (try `curl -s http://$(hostname -I | cut -d' ' -f1):8080/`) get "connection refused".

## Your task

Make the API reachable on the machine's network address, and keep it that way after a restart.
