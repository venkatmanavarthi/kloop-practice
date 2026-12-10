# Signals

You stop processes by sending **signals**. A program can catch most of them and clean up first:

    SIGTERM (15)  please stop: the default of kill, and what docker stop and systemd send
    SIGINT  (2)   Ctrl-C
    SIGHUP  (1)   the terminal went away; many daemons reload their config on it
    SIGKILL (9)   stop now: can't be caught, so no cleanup at all

    kill <pid>              # SIGTERM
    kill -9 <pid>           # SIGKILL: a last resort
    pkill -f <pattern>      # by command line

`bin/ticker` is running. It saves its count when it gets SIGTERM.

## Your task

Stop `ticker` so that it saves its count (see `logs/ticker.log`).
