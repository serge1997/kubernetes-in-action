## Cron Job
K8s scheduled task running at each time interval.

## CronJob properties

| Property | Location | Description | Default | Values |
|----------|----------|-------------|---------|--------|
| `schedule` | `spec` | When the job runs, using cron syntax. | None (required) | Cron expression, e.g. `*/15 * * * *` |
| `concurrencyPolicy` | `spec` | How to handle a new run when the previous one is still running. | `Allow` | `Allow`: runs concurrently<br>`Forbid`: skips the new run<br>`Replace`: cancels the old run and starts the new one |
| `startingDeadlineSeconds` | `spec` | How long a missed run can still be started late. | None | Positive integer (seconds) |
| `suspend` | `spec` | Pauses future runs without deleting the CronJob. | `false` | `true` / `false` |
| `successfulJobsHistoryLimit` | `spec` | How many completed jobs to keep. | `3` | Integer (`0` keeps none) |
| `failedJobsHistoryLimit` | `spec` | How many failed jobs to keep. | `1` | Integer (`0` keeps none) |
| `activeDeadlineSeconds` | `spec.jobTemplate.spec` | Maximum time a job may run before Kubernetes terminates it and marks it as failed. | None (no limit) | Positive integer (seconds). Should be greater than the schedule interval when used with `Forbid`. |
| `restartPolicy` | `spec.jobTemplate.spec.template.spec` | What to do when a container fails. | `Always` (not allowed in Jobs) | `OnFailure` or `Never` |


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