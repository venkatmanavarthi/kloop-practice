# Scaling down gently

When load drops, the HPA scales down too, but not at once: by default it waits for its
recommendation to stay low for 5 minutes (the **stabilization window**), then may remove every
surplus pod together. For a service whose traffic comes in waves, you may want it to scale down
more slowly, one pod at a time.

`behavior` tunes each direction separately:

    behavior:
      scaleDown:
        stabilizationWindowSeconds: 300     # use the highest recommendation of the last 5 minutes
        policies:
          - {type: Pods, value: 2, periodSeconds: 60}      # remove at most 2 pods a minute
          # - {type: Percent, value: 50, periodSeconds: 60}
      scaleUp:
        stabilizationWindowSeconds: 0

## Your task

Change the api HPA so that it scales down after **2 minutes** of low load, removing at most
**one pod per minute**.
