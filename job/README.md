## Job

A Job creates one or more Pods to run a task until it completes successfully, and then stops.

## Job properties

| Property | Location | Description | Default | Values |
|----------|----------|-------------|---------|--------|
| `ttlSecondsAfterFinished` | `spec` | Deletes the Job and its Pods x seconds after it finishes (success or failure). | None (not deleted) | Integer (e.g. `120`, `1200`) |
| `activeDeadlineSeconds` | `spec` | Terminates the Job after x seconds and marks it as failed with the `DeadlineExceeded` error. | None (no limit) | Integer (e.g. `300`, `628`) |
| `backoffLimit` | `spec` | Number of retries when the Job fails before it is marked as failed. | `6` | Integer (e.g. `3`, `5`, `8`) |
| `restartPolicy` | `spec.template.spec` | What to do when a container in the Pod fails. | None (required) | `OnFailure`: restarts the container in the same Pod<br>`Never`: creates a new Pod |