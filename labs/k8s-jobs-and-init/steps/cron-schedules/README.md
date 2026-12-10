# Cron schedules

A **CronJob** creates a Job on a schedule written in cron syntax: five fields, `minute hour day-of-month month day-of-week`. `*` means every; `*/15` every 15th.

    */15 * * * *     every 15 minutes
    0 * * * *        on the hour
    30 2 * * *       02:30 every day
    0 9 * * 1        09:00 on Mondays

Schedules run in the cluster's time zone (UTC here) unless the CronJob sets `timeZone`.

    kubectl -n shop get cronjobs
    kubectl -n shop create job --from=cronjob/<name> try-it-now     # run one now, without waiting

## Your task

Write the schedule for "at 02:30 every day" into `notes/nightly.txt`, and the one for "every 15 minutes" into `notes/quarter-hour.txt`.
