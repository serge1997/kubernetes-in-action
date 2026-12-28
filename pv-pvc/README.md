# PersistentVolume - PV and PersistentVolumeClaim - PVC

## Pvc properties
| Property | Location | Description | Default | Values |
|----------|----------|-------------|---------|--------|
| `storageClassName` | `spec` | with emapty string (""), use a manual PV created: disable a dynamic provision of default storage class (sc) | default storage class (`kubectl get sc`) | default storage class | 
`accessModes` | `spec` | array of accessModes | []string | `ReadWriteOnce`,`ReadOnlyMany`,`ReadWriteMany` and `ReadWriteOncePod` |
`storage` | `spec.resources.requests` | desired storage capacity | string, example(`storage: 500M`) |  |


## Access modes (accessModes)
| Mode | Sigla | Description |
|----------|----------|-------------|
| `ReadWriteOnce` | `RWO` | Read/Write in one NODE (Several pods in this node) |
| `ReadOnlyMany` | `ROX` | Only read in several NODE |
| `ReadWriteMany` | `RWX` | Read/Write in several NODE |
| `ReadWriteOncePod` | `RWOP` | A single POD in cluster can write and write |
