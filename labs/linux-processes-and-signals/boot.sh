# Like a server coming back up: clear pid files from before the restart, and start the services.
cd /lab 2>/dev/null || exit 0
pgrep -f '[h]ttpd -f -p 8080' >/dev/null || rm -f run/web.pid
pgrep -f '/lab/bin/[w]orker' >/dev/null || rm -f run/worker.pid
command -v busybox >/dev/null && ./services.sh start >/dev/null 2>&1
true
