# Run the nightly report now

The nightly report (a **CronJob**) failed last night, and the sales team needs the numbers this morning. Fix it, and run it now, without waiting for 02:00 or changing the schedule.

A CronJob creates a Job from its `jobTemplate` at each scheduled time. `kubectl create job <name> --from=cronjob/<cronjob>` creates one from the same template **right away**. Changing the template only affects Jobs created after the change.

## Your task

1. Run the report now and read why it fails.
2. Fix `k8s/report.yaml` (the report's settings say where to write the output: `/tmp/reports`).
3. Run it again and get it to complete. Keep the 02:00 schedule.
