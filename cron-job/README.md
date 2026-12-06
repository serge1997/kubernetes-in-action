## Cron Job
K8s scheduled task running at each time interval.
> **NOTE:**
> Setting the `concurrencyPolicy` property of a `CronJob` to `Forbid` prevents the next job from starting while the previous one is still running. But imagine the job keeps running for hours for some reason: the following executions would be skipped for as long as it lasts.
>
> To avoid this, it is recommended to combine `concurrencyPolicy: Forbid` with `activeDeadlineSeconds`. Set `activeDeadlineSeconds` to a value greater than the schedule interval (I call this the *tolerance time*). If the job is still running when that limit is reached, Kubernetes terminates it and marks it as failed, and the next job starts at the next scheduled interval.
```yaml
apiVersion: batch/v1
kind: CronJob
metadata:
  name: my-cronjob
spec: # CronJob spec
  schedule: "*/15 * * * *" # every 15 minutes
  concurrencyPolicy: Forbid
  jobTemplate:
    spec: # Job spec
      activeDeadlineSeconds: 1200   # 20 minutes (> 15-minute interval)
      template:
        spec: # Pod spec
          restartPolicy: OnFailure
          containers:
            - name: my-container
              image: my-image:latest